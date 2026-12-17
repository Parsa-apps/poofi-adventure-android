package ir.parsa.poofi;
import org.junit.Test;
import java.util.Random;
import static org.junit.Assert.*;
public class MemoryBoardTest {
 @Test public void allPairsComplete(){MemoryBoard b=new MemoryBoard(new Random(5));for(int s=0;s<4;s++){for(int i=0;i<8;i++)if(b.symbol(i)==s)b.pick(i);}assertTrue(b.complete());assertEquals(4,b.pairs());}
 @Test public void mismatchLocksUntilHidden(){MemoryBoard b=new MemoryBoard(new Random(5));int j=1;while(b.symbol(j)==b.symbol(0))j++;assertEquals(1,b.pick(0));assertEquals(3,b.pick(j));assertEquals(0,b.pick(2));b.hide();assertFalse(b.visible(0));assertFalse(b.visible(j));}
 @Test public void sameCardCannotMatch(){MemoryBoard b=new MemoryBoard(new Random(5));b.pick(0);assertEquals(0,b.pick(0));assertEquals(0,b.pairs());}
}
