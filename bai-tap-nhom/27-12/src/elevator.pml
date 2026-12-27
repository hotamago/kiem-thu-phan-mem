/* Mô hình thang máy 4 tầng – Nhóm 8, bài tập 27/12/2026. Chạy: bash run.sh */
#define N 4

bool req[N+1];           /* req[i]: có yêu cầu dừng ở tầng i */
byte floor     = 1;
bool door_open = false;
bool moving    = false;
bool up        = true;
bool served    = false;  /* đã phục vụ tầng hiện tại */

#define ABOVE ((floor<2 && req[2]) || (floor<3 && req[3]) || (floor<4 && req[4]))
#define BELOW ((floor>1 && req[1]) || (floor>2 && req[2]) || (floor>3 && req[3]))
#define OTHER (ABOVE || BELOW)
#define ANY   (req[1] || req[2] || req[3] || req[4])

#ifdef NAIVE
#define CAN_OPEN (req[floor])
#else
#define CAN_OPEN (req[floor] && (!served || !OTHER))
#endif

active proctype User() {
  byte f;
end:
  do
  :: atomic {
       select(f : 1 .. N);
       if
       :: !req[f] && !(floor == f && door_open) -> req[f] = true
       :: else -> skip
       fi
     }
  od
}

active proctype Controller() {
end_idle:
  do
  :: atomic { CAN_OPEN ->            /* mở cửa, xóa yêu cầu */
       door_open = true; req[floor] = false; served = true };
     door_open = false               /* đóng cửa */
  :: atomic { !CAN_OPEN && OTHER ->  /* chọn hướng, khởi hành */
       if
       :: up && !ABOVE  -> up = false
       :: !up && !BELOW -> up = true
       :: else -> skip
       fi;
       moving = true };
     do
     :: atomic { moving ->           /* đi một tầng */
          if
          :: up   -> floor++
          :: else -> floor--
          fi;
          served = false;
          if
          :: req[floor] -> moving = false
          :: else -> skip
          fi }
     :: !moving -> break
     od
  od
}
/* An toàn */
ltl p1 { [] !(moving && door_open) }
ltl p2 { [] (floor >= 1 && floor <= N) }
ltl p3 { [] (moving -> ANY) }
ltl p4 { [] (door_open -> !req[floor]) }
/* Hoạt động */
ltl p5_1 { [] (req[1] -> <> (floor == 1 && door_open)) }
ltl p5_2 { [] (req[2] -> <> (floor == 2 && door_open)) }
ltl p5_3 { [] (req[3] -> <> (floor == 3 && door_open)) }
ltl p5_4 { [] (req[4] -> <> (floor == 4 && door_open)) }
ltl p6 { [] (door_open -> <> !door_open) }
ltl p7 { [] (moving -> <> !moving) }

/* Thuộc tính bổ sung của từng thành viên */
/* B1 – quy tắc 3: yêu cầu được giữ cho tới khi cửa mở ở đúng tầng đó */
ltl b1_1 { [] (req[1] -> (req[1] U (floor == 1 && door_open))) }
ltl b1_2 { [] (req[2] -> (req[2] U (floor == 2 && door_open))) }
ltl b1_3 { [] (req[3] -> (req[3] U (floor == 3 && door_open))) }
ltl b1_4 { [] (req[4] -> (req[4] U (floor == 4 && door_open))) }
/* B2 – quy tắc 4, 5: đang chạy lên (xuống) thì phía trên (dưới) còn yêu cầu */
ltl b2 { [] (moving -> ((up && ABOVE) || (!up && BELOW))) }
/* B3 – quy tắc 6: chỉ đổi hướng khi phía trước hết yêu cầu */
ltl b3 { [] (((up && ABOVE) -> (up W !ABOVE)) && ((!up && BELOW) -> (!up W !BELOW))) }
/* B4 – quy tắc 8: đã phục vụ mà tầng khác chờ thì không mở cửa lại trước khi rời tầng */
ltl b4 { [] ((served && !door_open && OTHER) -> (!door_open W !served)) }
/* B5 – quy tắc 9: khi không còn yêu cầu mới thì cuối cùng thang đứng yên, đóng cửa */
ltl b5 { (<>[] !ANY) -> (<>[] (!moving && !door_open)) }
/* Đối chứng: cố ý sai, SPIN phải báo lỗi */
ltl sai_t4 { [] !(floor == 4 && door_open) }
