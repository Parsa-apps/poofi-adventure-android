package ir.parsa.poofi;
public final class QuestBook {
 public static final int COUNT=4;
 private final int[] goals={3,1,1,1};
 private int step, progress;
 public QuestBook(int step,int progress){this.step=Math.max(0,Math.min(COUNT,step));this.progress=this.step==COUNT?0:Math.max(0,Math.min(goals[this.step],progress));}
 public int step(){return step;}
 public int progress(){return progress;}
 public int goal(){return step==COUNT?0:goals[step];}
 public boolean ready(){return step<COUNT&&progress>=goal();}
 public void record(int event){if(step<COUNT&&event==step&&progress<goal())progress++;}
 public int claim(){if(!ready())return 0;int reward=5+step*5;step++;progress=0;return reward;}
}
