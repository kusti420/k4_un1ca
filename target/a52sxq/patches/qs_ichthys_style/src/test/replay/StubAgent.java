import java.lang.instrument.*;
import java.security.ProtectionDomain;
import java.util.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

public final class StubAgent {
    public static void premain(String args, Instrumentation inst) {
        inst.addTransformer(new ClassFileTransformer() {
            public byte[] transform(ClassLoader cl,String name,Class<?> old,ProtectionDomain domain,byte[] bytes) {
                if(name==null || !name.startsWith("android/"))return null;
                ClassNode cn=new ClassNode();
                new ClassReader(bytes).accept(cn,0);
                for(MethodNode m:cn.methods) {
                    if((m.access&Opcodes.ACC_ABSTRACT)!=0)continue;
                    if(m.name.equals("<init>")) {
                        // SDK stub constructors must still invoke their superclass constructor.
                        AbstractInsnNode end=null;
                        for(AbstractInsnNode i:m.instructions) {
                            if(i instanceof MethodInsnNode && ((MethodInsnNode)i).name.equals("<init>")){end=i;break;}
                        }
                        if(end==null)continue;
                        while(end.getNext()!=null)m.instructions.remove(end.getNext());
                        m.instructions.add(new InsnNode(Opcodes.RETURN));
                        continue;
                    }
                    m.access &= ~Opcodes.ACC_NATIVE;
                    m.instructions.clear();m.tryCatchBlocks.clear();
                    if(m.localVariables!=null)m.localVariables.clear();
                    Type ret=Type.getReturnType(m.desc);
                    String key=name.substring(name.lastIndexOf('/')+1)+"."+m.name;
                    Set<String> hooked=Set.of("View.getContext","View.setContentDescription","MediaSessionManager.getActiveSessions","MediaController.getMetadata","MediaController.getPlaybackState","MediaController.getSessionToken","MediaMetadata.getBitmap","MediaMetadata.getText","PlaybackState.getState","TextUtils.isEmpty","View.getLayoutParams","View.isAttachedToWindow","View.isLaidOut","View.isShown","View.getAlpha","ValueAnimator.ofFloat","Animator.addListener","ValueAnimator.cancel","View.setVisibility","View.getVisibility");
                    if(hooked.contains(key)){
                        boolean stat=(m.access&Opcodes.ACC_STATIC)!=0;
                        String desc=stat?m.desc:"(L"+name+";"+m.desc.substring(1);
                        int idx=0;
                        for(Type arg:Type.getArgumentTypes(desc)){
                            m.instructions.add(new VarInsnNode(arg.getOpcode(Opcodes.ILOAD),idx));
                            idx+=arg.getSize();
                        }
                        m.instructions.add(new MethodInsnNode(Opcodes.INVOKESTATIC,"com/android/systemui/samsung/quicksetting/shoal/ArtLifecycle",m.name,desc,false));
                    } else {
                        switch(ret.getSort()){
                            case Type.VOID:break;
                            case Type.ARRAY:case Type.OBJECT:m.instructions.add(new InsnNode(Opcodes.ACONST_NULL));break;
                            case Type.LONG:m.instructions.add(new InsnNode(Opcodes.LCONST_0));break;
                            case Type.FLOAT:m.instructions.add(new InsnNode(Opcodes.FCONST_0));break;
                            case Type.DOUBLE:m.instructions.add(new InsnNode(Opcodes.DCONST_0));break;
                            default:m.instructions.add(new InsnNode(Opcodes.ICONST_0));
                        }
                    }
                    m.instructions.add(new InsnNode(ret.getOpcode(Opcodes.IRETURN)));
                }
                // SystemUI uses these framework APIs absent from the public SDK stubs.
                if (name.equals("android/app/ActivityManager")) bridge(cn, "getCurrentUser", "()I", true);
                if (name.equals("android/os/UserHandle")) bridge(cn, "of", "(I)Landroid/os/UserHandle;", true);
                if (name.equals("android/media/session/MediaSessionManager")) {
                    bridge(cn, "getActiveSessionsForUser",
                            "(Landroid/content/ComponentName;Landroid/os/UserHandle;)Ljava/util/List;", false);
                    bridge(cn, "addOnActiveSessionsChangedListener", "(Landroid/content/ComponentName;"
                            + "Landroid/os/UserHandle;Ljava/util/concurrent/Executor;"
                            + "Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V", false);
                }
                ClassWriter wr=new ClassWriter(ClassWriter.COMPUTE_MAXS);cn.accept(wr);return wr.toByteArray();
            }
        });
    }

    private static void bridge(ClassNode cn, String name, String desc, boolean stat) {
        MethodNode m = new MethodNode(Opcodes.ACC_PUBLIC | (stat ? Opcodes.ACC_STATIC : 0), name, desc, null, null);
        int i = stat ? 0 : 1;
        for (Type arg : Type.getArgumentTypes(desc)) {
            m.visitVarInsn(arg.getOpcode(Opcodes.ILOAD), i);
            i += arg.getSize();
        }
        m.visitMethodInsn(Opcodes.INVOKESTATIC, "com/android/systemui/samsung/quicksetting/shoal/ArtLifecycle",
                name, desc, false);
        m.visitInsn(Type.getReturnType(desc).getOpcode(Opcodes.IRETURN));
        cn.methods.add(m);
    }
}
