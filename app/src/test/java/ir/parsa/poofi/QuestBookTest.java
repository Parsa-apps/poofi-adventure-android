package ir.parsa.poofi;
import org.junit.Test;
import static org.junit.Assert.*;
public class QuestBookTest {
 @Test public void ignoresWrongEvent(){QuestBook q=new QuestBook(0,0);q.record(1);assertEquals(0,q.progress());assertEquals(0,q.claim());}
 @Test public void firstQuestRequiresThreeFeeds(){QuestBook q=new QuestBook(0,0);q.record(0);q.record(0);assertFalse(q.ready());q.record(0);assertTrue(q.ready());assertEquals(5,q.claim());assertEquals(0,q.claim());assertEquals(1,q.step());}
 @Test public void restoresProgress(){QuestBook q=new QuestBook(0,2);q.record(0);assertTrue(q.ready());}
 @Test public void finalQuestCompletes(){QuestBook q=new QuestBook(3,1);assertEquals(20,q.claim());assertEquals(QuestBook.COUNT,q.step());q.record(3);assertEquals(0,q.claim());}
}
