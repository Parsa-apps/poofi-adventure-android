using UnityEngine;
namespace Fandoqi.World {
[RequireComponent(typeof(CharacterController))]
public sealed class IslandPlayer : MonoBehaviour {
 public float speed=4, gravity=-20, jumpHeight=1.1f;
 CharacterController motor; Vector2 touch; float vertical; bool jump;
 public Transform visual;
 public float MoveAmount {get;private set;}
 void Awake(){motor=GetComponent<CharacterController>();}
 public void InputMove(Vector2 value){touch=Vector2.ClampMagnitude(value,1);}
 public void Jump(){jump=true;}
 public void Teleport(Vector3 position){motor.enabled=false;transform.position=position;motor.enabled=true;vertical=0;jump=false;touch=Vector2.zero;}
 void Update(){
 Vector2 keyboard=Vector2.zero;
 #if ENABLE_LEGACY_INPUT_MANAGER
 keyboard=new Vector2(Input.GetAxisRaw("Horizontal"),Input.GetAxisRaw("Vertical"));
 if(Input.GetKeyDown(KeyCode.Space))jump=true;
 #endif
 Vector2 input=Vector2.ClampMagnitude(touch+keyboard,1);
 MoveAmount=input.magnitude;
 Vector3 direction=new Vector3(input.x,0,input.y);
 if(motor.isGrounded){vertical=-2;if(jump)vertical=Mathf.Sqrt(-2*gravity*jumpHeight);}
 jump=false;vertical+=gravity*Time.deltaTime;
 motor.Move((direction*speed+Vector3.up*vertical)*Time.deltaTime);
 if(direction.sqrMagnitude>.01f && visual!=null)visual.rotation=Quaternion.Slerp(visual.rotation,Quaternion.LookRotation(direction),Time.deltaTime*12);
 if(transform.position.y<-8 || new Vector2(transform.position.x,transform.position.z).magnitude>17){motor.enabled=false;transform.position=new Vector3(0,2,0);motor.enabled=true;vertical=0;}
 }
}
}