/* offline: run Samsung audio effect libraries on a computed signal, print level per tone and time per effect */
typedef unsigned int u32; typedef int i32; typedef unsigned long u64; typedef long i64;
extern int printf(const char*,...); extern void exit(int); extern int atoi(const char*); extern double atof(const char*); extern int fflush(void*);
extern void*dlopen(const char*,int); extern void*dlsym(void*,const char*); extern char*dlerror(void); extern void*memset(void*,int,u64); extern void*memcpy(void*,const void*,u64); extern int strcmp(const char*,const char*);
extern double sin(double),cos(double),log10(double),sqrt(double),pow(double,double);
struct ts{i64 s,n;}; extern int clock_gettime(int,struct ts*);
typedef struct{u64 frames;void*raw;}ab; struct eif;
typedef struct{i32(*process)(struct eif**,ab*,ab*);i32(*command)(struct eif**,u32,u32,void*,u32*,void*);i32(*desc)(struct eif**,void*);i32(*rev)(struct eif**,ab*,ab*);}eif_t;
typedef struct{u32 tag,ver;const char*name,*impl;i32(*create)(const void*,i32,i32,eif_t***);i32(*release)(eif_t**);i32(*getd)(const void*,void*);}aeli;
typedef struct{ab b;u32 sr,ch;void*gp[3];unsigned char fmt,acc;unsigned short mask;}bc; typedef struct{bc i,o;}cfg;
#define N 960
static float buf[N*2];
static const char*L[]={"libsamsungSoundbooster_plus_legacy.so","libsoundboostereq_legacy.so","libaudiosaplus_sec_legacy.so","libswdap_legacy.so"};
static const unsigned char U[][16]={
{0xf0,0x45,0xde,0x50,0x4c,0x5d,0xe5,0x11,0x37,0xa8,0x08,0x00,0x20,0x0c,0x9a,0x66},
{0x5e,0xa3,0x4a,0xba,0x86,0xe8,0xec,0x11,0xea,0x8f,0x02,0x42,0xac,0x12,0x00,0x02},
{0x39,0xeb,0x65,0xcf,0x2f,0xce,0xa8,0x48,0x03,0xa9,0xce,0xb8,0x18,0xc0,0x67,0x45},
{0xa4,0x6d,0xb0,0x6a,0x16,0xc5,0x11,0x46,0x66,0x81,0x45,0x27,0x99,0x21,0x85,0x39}};
static double now(void){struct ts t;clock_gettime(2,&t);return t.s+t.n*1e-9;}
/* argv: chain digits, volume 0..1, level dBFS, setup 0|1 */
int main2(int c,char**v){
 eif_t**h[4];int n=0;const char*chain=v[1];float vol=atof(v[2]);double amp=pow(10,atof(v[3])/20);
 for(const char*p=chain;*p&&*p!='-';p++){int k=*p-'0';char path[200]="/system/lib64/";int q=14;for(const char*s=L[k];*s;)path[q++]=*s++;path[q]=0;
  void*d=dlopen(path,2);if(!d){printf("dlopen %s\n",dlerror());exit(2);}aeli*a=dlsym(d,"AELI");
  int r=a->create(U[k],atoi(v[4]),21,&h[n]);if(r){printf("create %d = %d\n",k,r);exit(3);}
  i32 rep=0;u32 rs=4;eif_t**e=h[n];cfg g;memset(&g,0,sizeof g);g.i.b.frames=g.o.b.frames=N;g.i.b.raw=g.o.b.raw=buf;g.i.sr=g.o.sr=48000;g.i.ch=g.o.ch=3;g.i.fmt=g.o.fmt=5;g.i.acc=1;g.o.acc=0;g.i.mask=g.o.mask=0xffff;
  int r0=(*e)->command((void*)e,0,sizeof g,&g,&rs,&rep);static u32 zz[64];for(u32 q=0;r0&&q<=64;q+=4){rs=4;r0=(*e)->command((void*)e,0,q,zz,&rs,&rep);if(!r0)printf("INIT size %u ok\n",q);}rs=4;rep=0;int r1=(*e)->command((void*)e,1,sizeof g,&g,&rs,&rep);i32 rep1=rep;
  u32 dev=2;int r2=(*e)->command((void*)e,9,4,&dev,&rs,&rep);
  u32 vv[2]={(u32)(vol*16777216.0f),(u32)(vol*16777216.0f)};u32 vr[2]={0,0};rs=8;int r3=(*e)->command((void*)e,10,8,vv,&rs,vr);
  rs=4;rep=0;int r4=(*e)->command((void*)e,3,0,0,&rs,&rep);
  printf("# %s init=%d cfg=%d/%d dev=%d vol=%d enable=%d/%d\n",L[k],r0,r1,rep1,r2,r3,r4,rep);n++;}
 static const double F[]={100,200,300,450,700,1000,1500,2200,3300,4700,7000,10000,14000};
 double T[4]={0},md=0;int per=0;printf("%s v=%.2f dB:",chain,vol);
 for(int f=0;f<13;f++){double re=0,im=0,w=2*3.14159265358979*F[f]/48000;u64 t=0;
  for(int b=0;b<60;b++){for(int i=0;i<N;i++,t++){float s=amp*sin(w*t);buf[2*i]=s;buf[2*i+1]=s*0.5f;}static float ref[N*2];memcpy(ref,buf,sizeof buf);
   for(int k=0;k<n;k++){ab x={N,buf},y={N,buf};double t0=now();(*h[k])->process((void*)h[k],&x,&y);T[k]+=now()-t0;}per++;if(b>2)for(int i=0;i<2*N;i++){double q=buf[i]-ref[i];if(q<0)q=-q;if(q>md)md=q;}
   if(b>=40)for(int i=0;i<N;i++){double p=w*(t-N+i);re+=buf[2*i]*cos(p);im+=buf[2*i]*sin(p);}}
  double g=2*sqrt(re*re+im*im)/(20.0*N)/amp;printf(" %.0f:%+.1f",F[f],20*log10(g+1e-9));}
 printf("");(void)md;printf("\n");for(int k=0;k<n;k++)printf("  us/period[%c]=%.1f",chain[k],T[k]/per*1e6);printf("\n");fflush(0);exit(0);}
__attribute__((naked,used))void _start(void){__asm__("mov x9,sp\n ldr x0,[x9]\n add x1,x9,#8\n and sp,x9,#-16\n bl go\n");}
__attribute__((used))void go(i64 c,char**v){main2(c,v);}
extern int vprintf(const char*,__builtin_va_list);
__attribute__((visibility("default")))int __android_log_print(int p,const char*t,const char*f,...){__builtin_va_list a;__builtin_va_start(a,f);printf("  LOG %s: ",t);vprintf(f,a);printf("\n");__builtin_va_end(a);return 0;}

extern void*fopen64(const char*,const char*);
static const char*fix(const char*p,char*o){const char*r=ROOT;const char*q=p;const char*w="/vendor/";int i=0;while(w[i]&&w[i]==p[i])i++;if(w[i])return p;while(*r)*o++=*r++;while(*q)*o++=*q++;*o=0;return 0;}
__attribute__((visibility("default")))void*fopen(const char*p,const char*m){char b[300];const char*r=fix(p,b);void*f=((void*(*)(const char*,const char*))dlsym((void*)-1L,"fopen"))(r?r:b,m);printf("  FOPEN %s %s\n",p,f?"ok":"none");return f;}
__attribute__((visibility("default")))int access(const char*p,int m){char b[300];const char*r=fix(p,b);return ((int(*)(const char*,int))dlsym((void*)-1L,"access"))(r?r:b,m);}
