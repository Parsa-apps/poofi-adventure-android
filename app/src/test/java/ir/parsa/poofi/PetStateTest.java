package ir.parsa.poofi;
import org.junit.Test;
import static org.junit.Assert.*;
public class PetStateTest {
 @Test public void feedingClamps(){PetState p=new PetState(0,95,98,0);p.feed();assertEquals(100,p.energy);assertEquals(100,p.joy);}
 @Test public void lowEnergyBlocksPlay(){PetState p=new PetState(0,5,50,0);assertFalse(p.play());assertEquals(0,p.stars);}
 @Test public void playRewards(){PetState p=new PetState(0,50,50,0);assertTrue(p.play());assertEquals(2,p.stars);assertEquals(40,p.energy);}
 @Test public void outfitCostsStars(){PetState p=new PetState(10,50,50,0);assertTrue(p.outfit());assertEquals(0,p.stars);assertEquals(1,p.outfit);}
 @Test public void ownedOutfitIsFreeToEquipAgain(){PetState p=new PetState(10,50,50,0);assertTrue(p.outfit());assertTrue(p.outfit());assertTrue(p.outfit());assertEquals(0,p.stars);}
 @Test public void restClamps(){PetState p=new PetState(0,90,50,0);p.rest();assertEquals(100,p.energy);}
}