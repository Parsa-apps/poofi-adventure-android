package ir.parsa.poofi;
import android.content.Context;
import android.graphics.*;
import android.view.*;
import android.widget.*;
public final class IslandMap extends FrameLayout {
 private final int[][] points={{25,67},{75,52},{25,37},{75,22},{50,86},{50,8}};
 private final Button[] nodes=new Button[6];
 public IslandMap(Context context,Runnable[] actions){super(context);addView(new Landscape(context),new LayoutParams(-1,-1));String[] names={"🏡 خانه","🌳 باغ","🎨 هنر","🧩 حافظه","🍎 غذا","🏆 گنج"};for(int i=0;i<nodes.length;i++){final int index=i;Button b=new Button(context);b.setText(names[i]);b.setAllCaps(false);b.setTextSize(15);b.setTextColor(0xff294c41);android.graphics.drawable.GradientDrawable d=new android.graphics.drawable.GradientDrawable();d.setColor(0xfffff4d8);d.setCornerRadius(24*getResources().getDisplayMetrics().density);b.setBackground(d);b.setElevation(4*getResources().getDisplayMetrics().density);nodes[i]=b;addView(b,new LayoutParams(1,1));b.setOnClickListener(v->actions[index].run());}}
 @Override protected void onMeasure(int ws,int hs){super.onMeasure(ws,hs);int w=getMeasuredWidth(),h=getMeasuredHeight();int bw=Math.max(1,w*42/100),bh=Math.max(1,h*12/100);for(Button b:nodes)b.measure(MeasureSpec.makeMeasureSpec(bw,MeasureSpec.EXACTLY),MeasureSpec.makeMeasureSpec(bh,MeasureSpec.EXACTLY));}
 @Override protected void onLayout(boolean changed,int l,int t,int r,int b){int w=r-l,h=b-t;getChildAt(0).layout(0,0,w,h);for(int i=0;i<nodes.length;i++){Button v=nodes[i];int x=w*points[i][0]/100-v.getMeasuredWidth()/2,y=h*points[i][1]/100-v.getMeasuredHeight()/2;v.layout(x,y,x+v.getMeasuredWidth(),y+v.getMeasuredHeight());}}
 private static final class Landscape extends View {
 private final Paint p=new Paint(Paint.ANTI_ALIAS_FLAG);
 Landscape(Context c){super(c);setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);}
 @Override protected void onDraw(Canvas c){super.onDraw(c);c.save();c.scale(getWidth()/320f,getHeight()/420f);p.setColor(0xffb5e3f5);c.drawRoundRect(0,0,320,420,24,24,p);p.setColor(0xfff5d69c);c.drawOval(12,5,308,415,p);p.setColor(0xffa4d48a);c.drawOval(23,16,297,404,p);Path path=new Path();path.moveTo(160,361);path.cubicTo(10,320,40,265,80,281);path.cubicTo(270,275,285,204,240,218);path.cubicTo(90,220,35,170,80,155);path.cubicTo(280,150,290,80,240,92);path.quadTo(160,65,160,34);p.setColor(0xfff9e6b9);p.setStyle(Paint.Style.STROKE);p.setStrokeWidth(18);p.setStrokeCap(Paint.Cap.ROUND);c.drawPath(path,p);p.setStyle(Paint.Style.FILL);for(int i=0;i<8;i++){float x=(i%2==0?38:282),y=45+i*46;p.setColor(0xffa16e48);c.drawRoundRect(x-3,y,x+3,y+22,3,3,p);p.setColor(0xff5ca46c);c.drawCircle(x,y,15,p);p.setColor(0xff86c477);c.drawCircle(x-4,y-5,10,p);}c.restore();}
 }
}
