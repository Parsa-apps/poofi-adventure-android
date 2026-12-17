using UnityEngine;
using UnityEditor;
using UnityEditor.SceneManagement;
using UnityEngine.SceneManagement;
using Fandoqi.World;
namespace Fandoqi.Editor {
public static class IslandSceneBuilder {
 static Material Mat(Color color){var m=new Material(Shader.Find("Standard"));m.color=color;return m;}
 static GameObject Shape(PrimitiveType type,string name,Vector3 position,Vector3 scale,Material material,Transform parent=null,bool solid=true){
 var g=GameObject.CreatePrimitive(type);g.name=name;if(parent)g.transform.SetParent(parent,false);g.transform.localPosition=position;g.transform.localScale=scale;g.GetComponent<Renderer>().sharedMaterial=material;if(!solid)Object.DestroyImmediate(g.GetComponent<Collider>());return g;}
 [MenuItem("Fandoqi/Create prototype scene")]
 public static void Build(){
 if(!Application.isBatchMode && !EditorSceneManager.SaveCurrentModifiedScenesIfUserWantsTo())return;
 var scene=EditorSceneManager.NewScene(NewSceneSetup.EmptyScene,NewSceneMode.Single);
 var grass=Mat(new Color(.35f,.7f,.36f));var sand=Mat(new Color(.93f,.77f,.49f));var water=Mat(new Color(.23f,.65f,.85f));var brown=Mat(new Color(.55f,.29f,.13f));var leaf=Mat(new Color(.22f,.53f,.25f));var gold=Mat(new Color(1,.73f,.12f));var cream=Mat(new Color(1,.86f,.65f));var dark=Mat(new Color(.13f,.08f,.06f));var roof=Mat(new Color(.79f,.24f,.2f));
 Shape(PrimitiveType.Cube,"Ocean",new Vector3(0,-1.7f,0),new Vector3(100,1,100),water,null,false);
 Shape(PrimitiveType.Cylinder,"Sand foundation",new Vector3(0,-.8f,0),new Vector3(33,.6f,33),sand);
 Shape(PrimitiveType.Cylinder,"Island lawn",new Vector3(0,-.2f,0),new Vector3(30,.2f,30),grass);
 var sun=new GameObject("Sun").AddComponent<Light>();sun.type=LightType.Directional;sun.intensity=1.2f;sun.transform.rotation=Quaternion.Euler(45,-35,0);
 RenderSettings.ambientLight=new Color(.65f,.67f,.7f);RenderSettings.fog=true;RenderSettings.fogColor=new Color(.66f,.84f,.92f);RenderSettings.fogStartDistance=28;RenderSettings.fogEndDistance=65;
 var session=new GameObject("Progress").AddComponent<IslandProgress>();
 var player=new GameObject("Player");player.transform.position=new Vector3(0,1.1f,0);var motor=player.AddComponent<CharacterController>();motor.height=1.8f;motor.radius=.42f;motor.center=Vector3.up*.9f;var move=player.AddComponent<IslandPlayer>();
 var visual=new GameObject("Procedural squirrel placeholder").transform;visual.SetParent(player.transform,false);move.visual=visual;
 Shape(PrimitiveType.Sphere,"Body",new Vector3(0,.66f,0),new Vector3(.8f,1,.62f),brown,visual,false);
 Shape(PrimitiveType.Sphere,"Head",new Vector3(0,1.4f,0),new Vector3(.95f,.84f,.78f),brown,visual,false);
 Shape(PrimitiveType.Sphere,"Muzzle",new Vector3(0,1.25f,.31f),new Vector3(.54f,.39f,.29f),cream,visual,false);
 for(int i=-1;i<=1;i+=2){Shape(PrimitiveType.Sphere,"Ear",new Vector3(i*.31f,1.83f,0),new Vector3(.23f,.46f,.25f),brown,visual,false);Shape(PrimitiveType.Sphere,"Eye",new Vector3(i*.22f,1.49f,.33f),new Vector3(.16f,.2f,.13f),dark,visual,false);Shape(PrimitiveType.Sphere,"Foot",new Vector3(i*.23f,.16f,.16f),new Vector3(.33f,.25f,.47f),cream,visual,false);}
 Shape(PrimitiveType.Sphere,"Tail",new Vector3(0,.96f,-.57f),new Vector3(.65f,1.35f,.65f),brown,visual,false);
 var motion=visual.gameObject.AddComponent<MascotMotion>();motion.player=move;motion.head=visual.Find("Head");motion.tail=visual.Find("Tail");foreach(Transform child in visual){if(child.name=="Foot"){if(child.localPosition.x<0)motion.leftFoot=child;else motion.rightFoot=child;}}
 var cam=new GameObject("Camera");cam.tag="MainCamera";var camera=cam.AddComponent<Camera>();camera.clearFlags=CameraClearFlags.SolidColor;camera.backgroundColor=RenderSettings.fogColor;cam.transform.position=new Vector3(0,8,-10);var follow=cam.AddComponent<FollowCamera>();follow.target=player.transform;
 for(int i=0;i<12;i++){float angle=i*Mathf.PI/6;var pos=new Vector3(Mathf.Cos(angle)*12,0,Mathf.Sin(angle)*12);Shape(PrimitiveType.Cylinder,"Trunk",pos+Vector3.up,new Vector3(.38f,1,.38f),brown);Shape(PrimitiveType.Sphere,"Canopy",pos+Vector3.up*2.7f,new Vector3(2.4f,2.4f,2.4f),leaf,null,false);}
 Shape(PrimitiveType.Cube,"House floor",new Vector3(0,.05f,9),new Vector3(4,.1f,4),cream);
 Shape(PrimitiveType.Cube,"Back wall",new Vector3(0,1.35f,11),new Vector3(4,2.7f,.2f),cream);
 for(int i=-1;i<=1;i+=2){Shape(PrimitiveType.Cube,"Side wall",new Vector3(i*2,1.35f,9),new Vector3(.2f,2.7f,4),cream);Shape(PrimitiveType.Cube,"Front wall",new Vector3(i*1.4f,1.35f,7),new Vector3(1.2f,2.7f,.2f),cream);}
 Shape(PrimitiveType.Cube,"Bed",new Vector3(-1,.35f,10),new Vector3(1.2f,.6f,1.4f),roof);
 Shape(PrimitiveType.Cube,"Table",new Vector3(1,.5f,10),new Vector3(1,1,1),brown);
 var home=new GameObject("Home interaction").AddComponent<IslandHome>();home.player=move;
 var poofi=new GameObject("Poofi companion");poofi.transform.position=new Vector3(5,0,4);var poofiVisual=new GameObject("Rabbit placeholder").transform;poofiVisual.SetParent(poofi.transform,false);
 var pink=Mat(new Color(1,.56f,.37f));
 Shape(PrimitiveType.Sphere,"Rabbit body",new Vector3(0,.55f,0),new Vector3(.7f,.9f,.6f),pink,poofiVisual,false);
 Shape(PrimitiveType.Sphere,"Rabbit head",new Vector3(0,1.2f,0),new Vector3(.85f,.7f,.7f),pink,poofiVisual,false);
 for(int i=-1;i<=1;i+=2){Shape(PrimitiveType.Sphere,"Ear",new Vector3(i*.22f,1.75f,0),new Vector3(.23f,.78f,.24f),pink,poofiVisual,false);Shape(PrimitiveType.Sphere,"Eye",new Vector3(i*.2f,1.25f,.31f),new Vector3(.13f,.19f,.12f),dark,poofiVisual,false);}
 var friend=poofi.AddComponent<PoofiFriend>();friend.player=player.transform;friend.visual=poofiVisual;
 var cycle=sun.gameObject.AddComponent<DayNightCycle>();cycle.sun=sun;cycle.worldCamera=camera;
 var goal=new GameObject("Home return zone");goal.transform.position=new Vector3(0,1,6.5f);var box=goal.AddComponent<BoxCollider>();box.size=new Vector3(4,2,2);box.isTrigger=true;var body=goal.AddComponent<Rigidbody>();body.isKinematic=true;body.useGravity=false;goal.AddComponent<HomeGoal>().progress=session;
 for(int i=0;i<10;i++){float angle=i*Mathf.PI*2/10;var star=Shape(PrimitiveType.Sphere,"Star "+i,new Vector3(Mathf.Cos(angle)*8,1,Mathf.Sin(angle)*8),Vector3.one*.55f,gold);star.GetComponent<Collider>().isTrigger=true;var rb=star.AddComponent<Rigidbody>();rb.isKinematic=true;rb.useGravity=false;var item=star.AddComponent<Collectible>();item.progress=session;item.id=i;}
 var gardenRoot=new GameObject("Garden");gardenRoot.transform.position=new Vector3(-5,0,3);
 Shape(PrimitiveType.Cube,"Soil",new Vector3(0,.1f,0),new Vector3(2,.2f,2),brown,gardenRoot.transform);
 var plant=new GameObject("Plant").transform;plant.SetParent(gardenRoot.transform,false);plant.localPosition=Vector3.up*.2f;
 Shape(PrimitiveType.Cylinder,"Stem",new Vector3(0,.45f,0),new Vector3(.12f,.45f,.12f),leaf,plant,false);
 Shape(PrimitiveType.Sphere,"Flower",new Vector3(0,1,0),Vector3.one*.55f,gold,plant,false);
 var garden=gardenRoot.AddComponent<IslandGarden>();garden.player=player.transform;garden.plant=plant;garden.progress=session;
 var hud=new GameObject("HUD").AddComponent<IslandHud>();hud.player=move;hud.progress=session;hud.garden=garden;hud.home=home;hud.friend=friend;
 if(!AssetDatabase.IsValidFolder("Assets/Scenes"))AssetDatabase.CreateFolder("Assets","Scenes");
 if(!AssetDatabase.IsValidFolder("Assets/Generated"))AssetDatabase.CreateFolder("Assets","Generated");
 Material[] materials={grass,sand,water,brown,leaf,gold,cream,dark,roof,pink};for(int i=0;i<materials.Length;i++){string path="Assets/Generated/Color"+i+".mat";path=AssetDatabase.GenerateUniqueAssetPath(path);AssetDatabase.CreateAsset(materials[i],path);}
 const string scenePath="Assets/Scenes/Island.unity";EditorSceneManager.SaveScene(scene,scenePath);EditorBuildSettings.scenes=new[]{new EditorBuildSettingsScene(scenePath,true)};AssetDatabase.SaveAssets();
 }
}
}