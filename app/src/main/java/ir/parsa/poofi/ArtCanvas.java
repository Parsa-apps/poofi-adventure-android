package ir.parsa.poofi;
import android.content.Context;
import android.graphics.*;
import android.view.*;
import java.util.ArrayList;
import java.io.*;
public final class ArtCanvas extends View {
 private final ArrayList<Stroke> strokes=new ArrayList<>();
 private Stroke current;
 private int color=0xffe85b79;
 private float brush=0.018f;
 private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG);
 private Bitmap saved;
 private int slot=0;
 public void slot(int s){slot=Math.max(0,Math.min(2,s));}
 private String fileName(){return slot==0?"painting.png":"painting_"+slot+".png";}
 static final class Stroke { final Path path=new Path(); final int color; final float width; Stroke(int c,float w){color=c;width=w;} }
 public ArtCanvas(Context c){super(c);setContentDescription("بوم نقاشی آزاد");setFocusable(true);}
 public void color(int c){color=c;}
 public void brush(boolean wide){brush=wide?0.045f:0.018f;}
 public void undo(){if(!strokes.isEmpty())strokes.remove(strokes.size()-1);current=null;invalidate();}
 public void clear(){strokes.clear();current=null;saved=null;invalidate();}
 private void render(Canvas c,int w,int h){c.drawColor(Color.WHITE);if(saved!=null){paint.setFilterBitmap(true);c.drawBitmap(saved,null,new Rect(0,0,w,h),paint);}c.save();c.scale(w,h);paint.setStyle(Paint.Style.STROKE);paint.setStrokeCap(Paint.Cap.ROUND);paint.setStrokeJoin(Paint.Join.ROUND);for(Stroke s:strokes){paint.setColor(s.color);paint.setStrokeWidth(s.width);c.drawPath(s.path,paint);}paint.setStyle(Paint.Style.FILL);c.restore();}
 @Override protected void onDraw(Canvas c){super.onDraw(c);render(c,getWidth(),getHeight());}
 @Override public boolean onTouchEvent(android.view.MotionEvent e){if(getWidth()==0||getHeight()==0)return false;float x=Math.max(0,Math.min(1,e.getX()/getWidth())),y=Math.max(0,Math.min(1,e.getY()/getHeight()));switch(e.getActionMasked()){case MotionEvent.ACTION_DOWN:if(strokes.size()>=500)return true;current=new Stroke(color,brush);current.path.moveTo(x,y);current.path.lineTo(x+.0001f,y+.0001f);strokes.add(current);break;case MotionEvent.ACTION_MOVE:if(current!=null)current.path.lineTo(x,y);break;case MotionEvent.ACTION_UP:current=null;performClick();break;case MotionEvent.ACTION_CANCEL:current=null;break;default:return true;}invalidate();return true;}
 @Override public boolean performClick(){super.performClick();return true;}
 public boolean saveArt(){if(getWidth()==0||getHeight()==0)return false;Bitmap b=Bitmap.createBitmap(768,Math.max(1,Math.min(1024,Math.round(768f*getHeight()/getWidth()))),Bitmap.Config.ARGB_8888);render(new Canvas(b),b.getWidth(),b.getHeight());android.util.AtomicFile file=new android.util.AtomicFile(new File(getContext().getFilesDir(),fileName()));FileOutputStream out=null;try{out=file.startWrite();if(!b.compress(Bitmap.CompressFormat.PNG,100,out))throw new IOException("encode");file.finishWrite(out);return true;}catch(IOException e){if(out!=null)file.failWrite(out);return false;}finally{b.recycle();}}
 public boolean loadArt(){android.util.AtomicFile file=new android.util.AtomicFile(new File(getContext().getFilesDir(),fileName()));try(InputStream in=file.openRead()){Bitmap b=BitmapFactory.decodeStream(in);if(b==null)return false;saved=b;strokes.clear();current=null;invalidate();return true;}catch(IOException e){return false;}}
}
