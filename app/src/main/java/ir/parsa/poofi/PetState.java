package ir.parsa.poofi;
public final class PetState {
 public int stars, energy, joy, outfit;
 public boolean unlocked;
 public PetState(int s,int e,int j,int o){stars=Math.max(0,s);energy=clamp(e);joy=clamp(j);outfit=o==1?1:0;unlocked=outfit==1;}
 static int clamp(int n){return Math.max(0,Math.min(100,n));}
 public void feed(){energy=clamp(energy+20);joy=clamp(joy+5);}
 public boolean play(){if(energy<10)return false;energy-=10;joy=clamp(joy+15);reward(2);return true;}
 public void rest(){energy=clamp(energy+30);}
 public void reward(int n){stars=(int)Math.min(Integer.MAX_VALUE,(long)stars+Math.max(0,n));}
 public boolean outfit(){if(outfit==1){outfit=0;return true;}if(!unlocked){if(stars<10)return false;stars-=10;unlocked=true;}outfit=1;return true;}
}