package ir.parsa.poofi;
import android.app.Activity;
import android.os.Bundle;
import android.os.CountDownTimer;
import android.content.SharedPreferences;
import android.graphics.*;
import android.graphics.drawable.GradientDrawable;
import android.view.*;
import android.widget.*;
import java.util.Random;
public class MainActivity extends Activity {
 PetState pet; SharedPreferences prefs; LinearLayout root; TextView stats; Bunny bunny; CountDownTimer timer; int hits; boolean active; final Random random=new Random();
 int dp(int n){return (int)(n*getResources().getDisplayMetrics().density+.5f);}
 @Override public void onCreate(Bundle b){super.onCreate(b);prefs=getSharedPreferences("pet",0);pet=new PetState(prefs.getInt("stars",0),prefs.getInt("energy",80),prefs.getInt("joy",70),prefs.getInt("outfit",0));home();}
 void save(){prefs.edit().putInt("stars",pet.stars).putInt("energy",pet.energy).putInt("joy",pet.joy).putInt("outfit",pet.outfit).apply();}
 GradientDrawable bg(int color,int radius){GradientDrawable d=new GradientDrawable();d.setColor(color);d.setCornerRadius(dp(radius));return d;}
 void screen(){root=new LinearLayout(this);root.setOrientation(1);root.setGravity(Gravity.CENTER_HORIZONTAL);root.setPadding(dp(20),dp(32),dp(20),dp(28));root.setBackgroundColor(0xffe7f7ef);root.setLayoutDirection(View.LAYOUT_DIRECTION_RTL);setContentView(root);root.setOnApplyWindowInsetsListener((v,i)->{v.setPadding(dp(20),dp(20)+i.getSystemWindowInsetTop(),dp(20),dp(20)+i.getSystemWindowInsetBottom());return i;});root.requestApplyInsets();}
 TextView label(String t,int size){TextView v=new TextView(this);v.setText(t);v.setTextSize(size);v.setTextColor(0xff284f48);v.setGravity(Gravity.CENTER);v.setPadding(0,dp(8),0,dp(8));root.addView(v,new LinearLayout.LayoutParams(-1,-2));return v;}
 void button(String t,int color,Runnable a){Button b=new Button(this);b.setText(t);b.setTextSize(17);b.setTextColor(0xff203d37);b.setAllCaps(false);b.setBackground(bg(color,22));LinearLayout.LayoutParams p=new LinearLayout.LayoutParams(-1,dp(52));p.topMargin=dp(8);root.addView(b,p);b.setOnClickListener(v->a.run());}
 void refresh(){stats.setText("⭐ "+pet.stars+"   |   انرژی "+pet.energy+"٪   |   شادی "+pet.joy+"٪");save();bunny.invalidate();}
 void home(){stop();screen();label("دنیای پوفی",30);label("امروز چه ماجرایی داریم؟",16);stats=label("",17);bunny=new Bunny();root.addView(bunny,new LinearLayout.LayoutParams(-1,0,1));button("🥕 هویج خوشمزه",0xffffdfae,()->{pet.feed();refresh();});button("💛 بازی با پوفی",0xffffedaa,()->{if(!pet.play())Toast.makeText(this,"پوفی گرسنه است!",0).show();refresh();});button("⭐ شکار ستاره‌ها",0xffc7d9ff,this::game);button("🎀 لباس ویژه · ۱۰ ستاره",0xffefcef2,()->{if(!pet.outfit())Toast.makeText(this,"۱۰ ستاره جمع کن!",0).show();refresh();});refresh();}
 void game(){stop();screen();label("شکار ستاره‌ها",28);TextView clock=label("۲۰ ثانیه",22);TextView count=label("ستاره: ۰",18);GridLayout grid=new GridLayout(this);grid.setColumnCount(3);grid.setRowCount(3);root.addView(grid,new LinearLayout.LayoutParams(-1,0,1));Button[] cells=new Button[9];hits=0;active=true;int[] target={random.nextInt(9)};for(int i=0;i<9;i++){final int index=i;Button b=new Button(this);cells[i]=b;GridLayout.LayoutParams p=new GridLayout.LayoutParams(GridLayout.spec(i/3,1f),GridLayout.spec(i%3,1f));p.width=0;p.height=0;p.setMargins(dp(4),dp(4),dp(4),dp(4));grid.addView(b,p);b.setTextSize(32);b.setBackground(bg(0xffffffff,18));b.setContentDescription("خانه "+(i+1));b.setOnClickListener(v->{if(active&&index==target[0]){hits++;count.setText("ستاره: "+hits);target[0]=(index+1+random.nextInt(8))%9;paintGrid(cells,target[0]);}});}paintGrid(cells,target[0]);button("بازگشت",0xffc9e6d9,this::home);timer=new CountDownTimer(20000,1000){public void onTick(long ms){clock.setText("زمان: "+((ms+999)/1000));}public void onFinish(){active=false;pet.reward(hits);save();screen();label("آفرین قهرمان!",30);label("⭐ "+hits+" ستاره جمع کردی",24);button("دوباره بازی کنیم",0xffffdfae,()->game());button("خانه پوفی",0xffc9e6d9,()->home());}}.start();}
 void paintGrid(Button[] cells,int target){for(int i=0;i<9;i++){cells[i].setText(i==target?"⭐":"·");cells[i].setContentDescription(i==target?"ستاره":"خانه خالی");}}
 void stop(){active=false;if(timer!=null){timer.cancel();timer=null;}}
 @Override protected void onStop(){super.onStop();if(active){home();}save();}
 @Override protected void onDestroy(){stop();super.onDestroy();}
 @Override public void onBackPressed(){if(active){home();}else super.onBackPressed();}
 class Bunny extends View {Paint p=new Paint(3);Bunny(){super(MainActivity.this);setContentDescription("پوفی خرگوش نارنجی");}void o(Canvas c,float a,float b,float d,float e,int k){p.setColor(k);c.drawOval(a,b,d,e,p);}protected void onDraw(Canvas c){float s=Math.min(getWidth()/320f,getHeight()/280f);c.save();c.translate((getWidth()-320*s)/2,(getHeight()-280*s)/2);c.scale(s,s);o(c,72,245,248,264,0xffb3daca);int orange=0xffffae69;o(c,90,8,138,140,orange);o(c,182,8,230,140,orange);o(c,103,23,125,108,0xfff78d9f);o(c,195,23,217,108,0xfff78d9f);o(c,98,157,222,250,orange);o(c,82,232,143,258,orange);o(c,177,232,238,258,orange);o(c,65,68,255,215,orange);o(c,103,142,217,206,0xfffff1da);o(c,117,112,140,150,0xff49332d);o(c,180,112,203,150,0xff49332d);o(c,122,116,130,125,-1);o(c,185,116,193,125,-1);o(c,149,150,171,163,0xff70443f);o(c,83,151,108,165,0xfff68f8a);o(c,212,151,237,165,0xfff68f8a);p.setColor(0xff70443f);p.setStyle(Paint.Style.STROKE);p.setStrokeWidth(4);c.drawArc(143,156,177,181,pet.joy>30?0:180,180,false,p);p.setStyle(Paint.Style.FILL);if(pet.outfit==1){p.setColor(0xff6688e8);Path path=new Path();path.moveTo(119,208);path.lineTo(201,208);path.lineTo(180,242);path.lineTo(160,226);path.lineTo(140,242);path.close();c.drawPath(path,p);}c.restore();}}
}
