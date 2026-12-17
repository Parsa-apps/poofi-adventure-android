using UnityEngine;
namespace Fandoqi.World {
public sealed class IslandHud:MonoBehaviour{
 public IslandPlayer player; public IslandProgress progress; public IslandGarden garden; public IslandHome home; public PoofiFriend friend;
 Vector2 center; int finger=-1; Vector2 axis;
 void Update(){
 float size=Mathf.Min(Screen.width,Screen.height)*.24f;center=new Vector2(size*.8f,size*.8f);
 bool found=false;
 for(int i=0;i<Input.touchCount;i++){Touch t=Input.GetTouch(i);if(t.phase==TouchPhase.Began && finger<0 && Vector2.Distance(t.position,center)<size){finger=t.fingerId;}if(t.fingerId!=finger)continue;found=true;if(t.phase==TouchPhase.Ended||t.phase==TouchPhase.Canceled){finger=-1;axis=Vector2.zero;}else axis=Vector2.ClampMagnitude((t.position-center)/(size*.45f),1);}
 if(!found){finger=-1;axis=Vector2.zero;}
 if(player)player.InputMove(axis);
 }
 void OnGUI(){
 float s=Mathf.Min(Screen.width,Screen.height)*.24f;
 GUI.skin.label.fontSize=Mathf.RoundToInt(s*.17f);GUI.skin.button.fontSize=Mathf.RoundToInt(s*.16f);
 GUI.Box(new Rect(12,12,Screen.width*.65f,s*.65f),"");
 GUI.Label(new Rect(24,18,Screen.width*.6f,s*.3f),"Stars: "+progress.Stars+" / "+progress.Goal);
 GUI.Label(new Rect(24,18+s*.3f,Screen.width*.6f,s*.3f),progress.Finished?"Treasure found!":progress.Stars>=progress.Goal?"Return to the house":"Explore the island");
 GUI.Box(new Rect(center.x-s*.5f,Screen.height-center.y-s*.5f,s,s),"");
 GUI.Box(new Rect(center.x+axis.x*s*.35f-s*.18f,Screen.height-center.y-axis.y*s*.35f-s*.18f,s*.36f,s*.36f),"");
 if(garden && garden.Nearby && garden.Stage<3 && GUI.Button(new Rect(Screen.width-s*2.5f,Screen.height-s*1.1f,s*1.3f,s*.7f),"Water"))garden.Tend();
 if(garden && garden.Nearby && garden.Stage==3)GUI.Label(new Rect(Screen.width*.4f,s*.75f,Screen.width*.6f,s*.3f),"Garden complete!");
 if(home && (home.Nearby||home.Inside) && GUI.Button(new Rect(Screen.width-s*2.5f,Screen.height-s*2f,s*1.3f,s*.7f),home.Inside?"Exit":"Enter"))home.Toggle();
 if(friend && friend.Nearby && GUI.Button(new Rect(Screen.width-s*4f,Screen.height-s*1.1f,s*1.3f,s*.7f),"Say hi"))friend.Greet();
 if(friend && friend.Greeting)GUI.Label(new Rect(24,s*.8f,Screen.width*.6f,s*.3f),"Poofi: Welcome, friend!");
 if(GUI.Button(new Rect(Screen.width-s*1.1f,Screen.height-s*1.1f,s*.9f,s*.7f),"Jump"))player.Jump();
 }
}
}