package ir.parsa.poofi;
import java.util.Random;
public final class MemoryBoard {
 private final int[] cards={0,0,1,1,2,2,3,3};
 private final boolean[] matched=new boolean[8];
 private int first=-1,second=-1,pairs;
 public MemoryBoard(Random random){for(int i=7;i>0;i--){int j=random.nextInt(i+1);int t=cards[i];cards[i]=cards[j];cards[j]=t;}}
 public int pick(int i){if(i<0||i>=8||matched[i]||i==first||second!=-1)return 0;if(first==-1){first=i;return 1;}if(cards[first]==cards[i]){matched[first]=matched[i]=true;first=-1;pairs++;return 2;}second=i;return 3;}
 public void hide(){if(second!=-1){first=second=-1;}}
 public boolean visible(int i){return matched[i]||first==i||second==i;}
 public boolean matched(int i){return matched[i];}
 public int symbol(int i){return cards[i];}
 public int pairs(){return pairs;}
 public boolean complete(){return pairs==4;}
}
