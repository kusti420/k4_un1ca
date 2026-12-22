import java.util.ArrayList;

class RadioResponseInfo {
  int error;
  RadioResponseInfo(int e) {
    error = e;
  }
}
class SetupDataCallResult {
  int id;
  SetupDataCallResult(int i) {
    id = i;
  }
}
class LinkAddress {}
class DataCallResponse {
  final int id;
  DataCallResponse(int id) { this.id = id; }
  ArrayList<LinkAddress> getAddresses() {
    ArrayList<LinkAddress> links = new ArrayList<>();
    if (id == -3) links.add(null); // convertToLinkAddress rejected a malformed IP
    if (id != 10) links.add(new LinkAddress());
    return links;
  }
}
class RILUtils {
  static int converted;
  static String requestToString(int x) {
    return "DATA_CALL_LIST";
  }
  static DataCallResponse convertDataCallResultToMultiMtu(Object row) {
    converted++;
    if (!(row instanceof SetupDataCallResult)) return null;
    int id = ((SetupDataCallResult) row).id;
    if (id == -2) throw new IllegalArgumentException("Invalid prefix");
    return new DataCallResponse(id);
  }
}
class RILRequest {
  int mRequest = 57;
  Object mResult = new Object();
}
class RIL {
  RILRequest request = new RILRequest();
  int done;
  int errorAtCompletion = -1;
  Object payload;
  void riljLog(String s) {}
  RILRequest processResponse(RadioResponseInfo i) {
    return request;
  }
  void processResponseDone(RILRequest r, RadioResponseInfo i, Object value) {
    if (r != request)
      throw new AssertionError();
    done++;
    errorAtCompletion = i.error;
    payload = value;
  }
}
class CallbackTest {
  static void check(boolean ok) {
    if (!ok)
      throw new AssertionError();
  }
  // Test invalid lists inside each original group, including first, middle and last row.
  @SuppressWarnings({"rawtypes", "unchecked"})
  static void malformed(int size, int error, boolean matched) {
    for (int fault : new int[] {-1, -2, -3, -4}) {
      for (int pos = 0; pos < Math.max(1, size); pos++) {
        RadioResponse rr = new RadioResponse();
        rr.mRil = new RIL();
        if (!matched) rr.mRil.request = null;
        RadioResponse.delivered.clear();
        RILUtils.converted = 0;
        ArrayList rows = new ArrayList();
        for (int i = 0; i < size; i++) {
          if (i != pos) rows.add(new SetupDataCallResult(i + 10));
          else if (fault == -1) rows.add(null);
          else if (fault == -4) rows.add(new Object()); // unsupported row type
          else rows.add(new SetupDataCallResult(fault));
        }
        RadioResponseInfo info = new RadioResponseInfo(error);
        rr.getDataCallListResponse(info, size == 0 ? null : rows);
        check(rr.mRil.done == (matched ? 1 : 0));
        check(info.error == (matched && error == 0 ? 66 : error));
        check(rr.mRil.errorAtCompletion == (matched ? info.error : -1));
        check(RadioResponse.delivered.isEmpty() && rr.mRil.payload == null);
        check(RILUtils.converted == (matched && error == 0 && size != 0 ? pos + 1 : 0));
      }
      if (size == 0) break;
    }
  }
  public static void main(String[] args) {
    boolean fixed = args[0].equals("candidate");
    int cases = 0;
    for (int size : new int[] {0, 1, 3})
      for (int error : new int[] {0, 1, 6, 27})
        for (boolean matched : new boolean[] {false, true}) {
          RadioResponse rr = new RadioResponse();
          rr.mRil = new RIL();
          if (!matched)
            rr.mRil.request = null;
          RadioResponse.delivered.clear();
          RILUtils.converted = 0;
          ArrayList<SetupDataCallResult> rows = new ArrayList<>();
          ArrayList<Integer> want = new ArrayList<>();
          for (int i = 0; i < size; i++) {
            rows.add(new SetupDataCallResult(10 + i));
            want.add(10 + i);
          }
          RadioResponseInfo info = new RadioResponseInfo(error);
          rr.getDataCallListResponse(info, rows);
          check(rr.mRil.done == (matched ? 1 : 0));
          check(info.error == (matched && !fixed ? 6 : error));
          check(rr.mRil.errorAtCompletion == (matched ? info.error : -1));
          boolean success = fixed && matched && error == 0;
          check(RILUtils.converted == (success ? size : 0));
          check(RadioResponse.delivered.size() == (success ? 1 : 0));
          if (success) {
            check(rr.mRil.payload == RadioResponse.delivered.get(0));
            ArrayList<Integer> have = new ArrayList<>();
            for (Object call : (ArrayList<?>) rr.mRil.payload) have.add(((DataCallResponse)call).id);
            check(want.equals(have));
          } else
            check(rr.mRil.payload == null);
          if (fixed) malformed(size, error, matched);
          cases++;
        }
    System.out.println(args[0] + ": " + cases + " callback cases passed");
  }
}
