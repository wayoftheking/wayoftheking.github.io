#version 300 es
precision highp float;
out vec4 o; uniform vec2 R; uniform vec2 J; uniform float N; // N: 0 day, 1 night
const float F=1.8, HZ=-0.40; const vec2 STAR=vec2(0.,-0.145);
float h1(vec2 p){vec3 q=fract(vec3(p.xyx)*.1031);q+=dot(q,q.yzx+33.33);return fract((q.x+q.y)*q.z);}
float h3(vec3 p){p=fract(p*.1031);p+=dot(p,p.zyx+31.32);return fract((p.x+p.y)*p.z);}
float n2(vec2 p){vec2 i=floor(p),f=fract(p);f=f*f*f*(f*(f*6.-15.)+10.);return mix(mix(h1(i),h1(i+vec2(1,0)),f.x),mix(h1(i+vec2(0,1)),h1(i+1.),f.x),f.y);}
float n3(vec3 p){vec3 i=floor(p),f=fract(p);f=f*f*(3.-2.*f);
 return mix(mix(mix(h3(i),h3(i+vec3(1,0,0)),f.x),mix(h3(i+vec3(0,1,0)),h3(i+vec3(1,1,0)),f.x),f.y),mix(mix(h3(i+vec3(0,0,1)),h3(i+vec3(1,0,1)),f.x),mix(h3(i+vec3(0,1,1)),h3(i+1.),f.x),f.y),f.z);}
const mat2 M=mat2(.8,.6,-.6,.8);
float fbm(vec2 p,int k){float a=.5,s=0.;for(int i=0;i<k;i++){s+=a*n2(p);p=M*p*2.03;a*=.5;}return s;}
float fb3(vec3 p,int k){float a=.5,s=0.;for(int i=0;i<k;i++){s+=a*n3(p);p=p*2.02+vec3(1.7,9.2,3.1);p.xz=M*p.xz;a*=.5;}return s;}
float ridge(vec2 p,int k){float a=.5,s=0.,w=1.;for(int i=0;i<k;i++){float n=1.-abs(2.*n2(p)-1.);n*=n;s+=a*n*w;w=clamp(n*1.6,0.,1.);p=M*p*2.05;a*=.5;}return s;}
float pathX(float z){float t=clamp((85.-z)/60.,0.,1.);return 9.*sin(t*6.6)*t*(1.-.25*t)+1.5*t;}
float H(vec2 p,int k){
 float x=p.x,z=p.y;
 float s=smoothstep(24.,86.,z)*(1.-smoothstep(92.,170.,z));
 float hill=10.6*s*exp(-x*x/(2.*42.*42.));
 float h=-9.+hill;
 h+=(fbm(p*.045+3.,3)-.45)*5.4*(1.-.8*exp(-x*x/420.));
 h+=(fbm(p*.35,k>5?4:2)-.5)*.35;
 float v=smoothstep(110.,240.,z);
 h-=v*14.;
 float sx=abs(x)/max(z,1.);
 float r1=smoothstep(170.,330.,z)*(1.-smoothstep(420.,560.,z));
 h+=r1*(ridge(p*.0085+vec2(2.3,.7),k)*52.)*(.35+1.1*smoothstep(.05,.75,sx));
 float r2=smoothstep(560.,900.,z);
 h+=r2*(ridge(p*.0036+vec2(7.1,3.3),k)*205.)*(.36+1.15*smoothstep(.02,.8,sx));
 float d=abs(x-pathX(z));
 if(z<95.)h-=.22*(1.-smoothstep(1.,1.9,d));
 return h;}
const int NT=22;
vec3 tree(int i){ // x,z,scale ; negative scale = olive tree
 vec2 t[22]=vec2[22](vec2(-20,58),vec2(-23.5,61),vec2(-17.5,63),vec2(21,60),vec2(24.5,57),vec2(27.5,62),vec2(-9.5,80),vec2(-12,82),vec2(11.5,81),vec2(-39,56),vec2(-42.5,60),vec2(41,58),vec2(45,63),vec2(-33,72),vec2(35,75),
  vec2(-28,50),vec2(31,49),vec2(-14,71),vec2(16.5,72),vec2(-47,68),vec2(-25,75),vec2(26,78));
 float s=.8+.45*h1(t[i]);return vec3(t[i],i>14?s*.72:s);}
float mapT(vec3 p,out float id){float d=1e9;id=0.;
 for(int i=0;i<NT;i++){vec3 t=tree(i);vec2 q=p.xz-t.xy;float r=length(q);if(r>9.){d=min(d,r-5.);continue;}
  float g=H(t.xy,3),s=abs(t.z),e;
  if(t.z>0.){float y=(p.y-g)/(6.6*s);float w=.92*s*pow(max(sin(3.1416*clamp(y*.93+.07,0.,1.)),0.),.75)*(1.15-.75*y);
   e=(r-w)*.6;e=max(e,(y-1.)*4.);e=max(e,-y*4.);e-=.32*(fb3(p*vec3(2.4,1.3,2.4),4)-.5)*s;}
  else{vec3 c=vec3(t.x,g+2.4*s,t.y);e=(length((p-c)*vec3(1,1.25,1))-1.75*s)*.7;e-=.95*(fb3(p*1.5,4)-.5);
   vec2 b=q-vec2(.15*sin(p.y*2.),0);e=min(e,max(length(b)-.2*s,p.y-c.y));}
  if(e<d){d=e;id=t.z>0.?1.:2.;}}
 return d;}
float march(vec3 ro,vec3 rd,out float id){float t=6.;id=-1.;float d,ti;
 for(int i=0;i<620;i++){vec3 p=ro+rd*t;if(p.y>230.||t>1700.)return -1.;
  float g=(p.y-H(p.xz,5))*(t<120.?.42:.33);d=g;ti=0.;
  if(p.z>40.&&p.z<92.&&p.y<12.){float k;float e=mapT(p,k);if(e<d){d=e;ti=k;}}
  if(d<.0009*t){id=ti;return t;}t+=max(d,.0006*t);}
 return -1.;}
float shadow(vec3 p,vec3 l){float r=1.,t=.15;for(int i=0;i<70;i++){vec3 q=p+l*t;float d=q.y-H(q.xz,3);float k;if(q.z>38.&&q.z<95.&&q.y<12.)d=min(d,mapT(q,k));r=min(r,9.*d/t);t+=clamp(d*.6,.12,14.);if(r<.01||t>420.)break;}r=clamp(r,0.,1.);return r*r*(3.-2.*r);}
vec3 sky(vec2 s){float y=clamp((s.y-HZ)/1.4,0.,1.);vec3 c;
 if(N<.5){c=mix(vec3(.52,.68,.84),vec3(.20,.45,.80),smoothstep(0.,.26,y));c=mix(c,vec3(.022,.115,.40),smoothstep(.13,.41,y));c=mix(c,vec3(.010,.055,.25),smoothstep(.45,1.,y));}
 else{c=mix(mix(vec3(.10,.17,.36),vec3(.85,.48,.17),exp(-s.x*s.x*2.6)),vec3(.075,.17,.50),smoothstep(-.03,.20,y));c=mix(c,vec3(.030,.075,.33),smoothstep(.08,.33,y));c=mix(c,vec3(.008,.017,.075),smoothstep(.30,.85,y));
  c*=mix(1.,.62,smoothstep(.3,1.5,abs(s.x)));}
 return c;}
vec3 starGlow(vec2 s){vec2 d=s-STAR;float r=length(d);vec3 w=N<.5?mix(vec3(1.,.93,.78),vec3(1.,.74,.36),smoothstep(.02,.40,r)):mix(vec3(1.,.93,.80),vec3(.95,.66,.38),smoothstep(.02,.45,r));
 float g=(N<.5?.13:.10)*exp(-r*3.0)+(N<.5?.16:.17)*exp(-r*8.)+.25*exp(-r*38.);
 float a=atan(d.y,d.x);float ray=.55*n2(vec2(a*9.+20.,1.3))+.45*n2(vec2(a*23.+50.,4.7));
 g+=pow(ray,3.)*exp(-r*3.3)*1.25*(N<.5?.42:.30)*smoothstep(.0,.30,r);
 return w*g;}
const float U=.0062;
float starShape(vec2 s){vec2 d=(s-STAR)/U;d.x=abs(d.x);float L=d.y>0.?26.:36.;float y=abs(d.y);
 // edges: tip (0,L) to notch (5,5), and notch to side tip (24,0)
 float a=(5.-0.)*(y-L)-(5.-L)*(d.x-0.);a/=length(vec2(5.,L-5.));
 float b=(24.-5.)*(y-5.)-(0.-5.)*(d.x-5.);b/=length(vec2(19.,5.));
 return -(d.x<y*1.0?a:b);} // inside > 0, in logo units
vec3 starLight(vec2 s){float k=starShape(s);vec2 d=(s-STAR)/U;float r=length(d*vec2(1.05,d.y>0.?.95:.72));
 float core=exp(-r*r*.012),arm=exp(-r*.085);                     // bright heart, arms thinning out into light
 float body=smoothstep(-1.1,2.6,k);                               // soft edge, no outline
 float near=exp(min(k,0.)*.50)*arm,wide=exp(-r*.060),haze=exp(-length((s-STAR)*vec2(.75,1.25))*4.2);
 vec2 a=abs(d);float gl=exp(-a.x*2.2)*exp(-a.y*.052)+.8*exp(-a.y*2.2)*exp(-a.x*.062);
 vec3 hot=vec3(1.,.94,.80),gold=N<.5?vec3(1.,.77,.36):vec3(1.,.70,.30);
 return mix(gold,hot,clamp(core*1.4,0.,1.))*body*(5.5*core+3.0*arm+.35)+gold*near*.85+gold*wide*(N<.5?.42:.40)+gold*haze*(N<.5?.20:.13)+hot*gl*.60;}
vec3 stars(vec2 s){vec3 c=vec3(0);
 // Milky Way: a band rising from the right of the star to the upper left
 vec2 u=normalize(vec2(-.30,.95));vec2 b0=s-vec2(1.02,-.05);float al=dot(b0,u),ac=dot(b0,vec2(-u.y,u.x));ac+=.10*(fbm(s*1.7+3.,4)-.5);
 float wd=.27+.05*al;float band=exp(-pow(ac/wd,2.)),core=exp(-pow(ac/(wd*.42),2.));
 float cl=fbm(s*3.1+9.,7),du=fbm(s*vec2(4.4,4.1)+vec2(4.,1.)+.8*cl,7);
 float lane=.8*smoothstep(.40,.72,du)*exp(-pow((ac-.015)/(wd*.5),2.));
 float mw=band*(.42+.6*smoothstep(.2,.8,cl))+core*(.16+.34*smoothstep(.2,.8,cl));mw*=1.-.86*lane;
 c+=mw*mix(vec3(.060,.095,.27),vec3(.30,.26,.30),clamp(core*1.1*(.4+cl),0.,1.))*.62*smoothstep(-.25,.55,s.y);
 c+=vec3(.16,.06,.10)*core*smoothstep(.60,.78,fbm(s*6.+40.,5))*.30;
 for(int k=0;k<5;k++){float g=11.*pow(1.95,float(k));vec2 q=s*g+float(k)*17.3;vec2 i=floor(q),f=fract(q)-.5;float r=h1(i+float(k)*7.7);
  float th=k==0?.90:k==1?.88:mix(.93,k==2?.86:.60,band*(1.-.7*lane));if(r>th){vec2 of=(vec2(h1(i+3.1),h1(i+8.4))-.5)*.6;float m=h1(i+5.5);vec2 dd=(f-of)/g;float rad=length(dd);
   float sz=(k==0?.0030:k==1?.0022:k==2?.0016:.0012)*(.65+.6*m);float I=exp(-rad*rad/(sz*sz))*(k==0?1.6:k==1?1.05:k==2?.7:.34)*(.35+.9*m*m);
   if(k==0){I+=.10*exp(-rad*85.)*m;I+=.55*m*exp(-abs(dd.x)*900.)*exp(-abs(dd.y)*90.)+.55*m*exp(-abs(dd.y)*900.)*exp(-abs(dd.x)*90.);}
   c+=mix(mix(vec3(1.,.80,.58),vec3(.62,.76,1.),h1(i+1.9)),vec3(1),.35)*I;}}
 return c*smoothstep(-.24,.30,s.y);}
float cden(vec3 p){float y=(p.y-150.)/110.;if(y<0.||y>1.)return 0.;vec3 q=p*.0072;float base=fb3(q*vec3(1.,1.15,1.)+vec3(11.4,0.,3.7),6);
 float side=smoothstep(.16,.60,abs(p.x)/p.z);float cov=mix(.72,.485,side)+.10*smoothstep(.42,.75,p.y/p.z);base+=.075*(fb3(q*9.,4)-.47);
 float prof=smoothstep(0.,.08,y)*smoothstep(1.,.25,y);float d=base-cov-(1.-prof)*.24;return clamp(d*9.,0.,1.);}
vec4 clouds(vec3 ro,vec3 rd,vec3 l,float jit){if(rd.y<.035)return vec4(0);float a=(150.-ro.y)/rd.y,b=(260.-ro.y)/rd.y;b=min(b,a+900.);if(a>3300.)return vec4(0);float st=(b-a)/140.;float T=1.;vec3 c=vec3(0);
 float ph=.75+.9*pow(max(dot(rd,normalize(vec3(STAR.x,STAR.y-HZ,F))),0.),14.);
 for(int i=0;i<140;i++){vec3 p=ro+rd*(a+st*(float(i)+jit));float d=cden(p);if(d>.005){float s=0.;for(int j=1;j<7;j++)s+=cden(p+l*float(j)*9.)*9.;
   float li=exp(-s*.055)*.85+.15*exp(-s*.012);float pw=1.-.5*exp(-d*4.);vec3 L=vec3(1.18,1.08,.94)*li*ph*pw*1.75+vec3(.50,.62,.80)*(.72+.35*(p.y-150.)/110.);
   float al=1.-exp(-d*st*.05);c+=T*al*L;T*=1.-al;if(T<.01)break;}}
 float f=exp(-a*.00042);return vec4(c*f+ (1.-T)*(1.-f)*sky(vec2(0,rd.y/rd.z*F+HZ)),(1.-T));}
void main(){vec2 s=(2.*(gl_FragCoord.xy+J)-R)/R.y;vec3 ro=vec3(0,0,0),rd=normalize(vec3(s.x,s.y-HZ,F));
 vec3 starD=normalize(vec3(STAR.x,STAR.y-HZ,F));
 vec3 l=N<.5?normalize(vec3(-.74,.40,.36)):normalize(vec3(0.05,.30,.9));
 float jit=h1(gl_FragCoord.xy+J*91.);
 float id;float t=march(ro,rd,id);vec3 c;vec3 sk=sky(s);
 if(t<0.){c=sk;if(N>.5){c+=stars(s);
   float w=fbm(vec2(s.x*1.3+3.,(s.y-HZ)*9.),6);float cl=smoothstep(.5,.85,w)*smoothstep(.03,.12,s.y-HZ)*smoothstep(.62,.2,s.y-HZ);c=mix(c,mix(vec3(.80,.42,.16),vec3(.06,.10,.32),smoothstep(.02,.34,s.y-HZ)),cl*.55);}
  else{vec4 k=clouds(ro,rd,l,jit);c=c*(1.-k.a)+k.rgb;
   float ci=fbm(vec2(s.x*1.1+s.y*1.5+5.,s.y*5.-s.x*.6),6);c=mix(c,vec3(.88,.94,1.),.26*smoothstep(.52,.85,ci)*(1.-k.a)*smoothstep(.15,.8,abs(s.x)));}
 }else{
  vec3 p=ro+rd*t;float e=max(.02,.0011*t);vec3 n;float dum;
  if(id<.5)n=normalize(vec3(H(p.xz-vec2(e,0),7)-H(p.xz+vec2(e,0),7),2.*e,H(p.xz-vec2(0,e),7)-H(p.xz+vec2(0,e),7)));
  else{vec2 k=vec2(.05,0);n=normalize(vec3(mapT(p+k.xyy,dum)-mapT(p-k.xyy,dum),mapT(p+k.yxy,dum)-mapT(p-k.yxy,dum),mapT(p+k.yyx,dum)-mapT(p-k.yyx,dum)));}
  vec3 al;float pathM=0.,trans=0.;
  if(id>.5){float v=fb3(p*3.,4);al=id<1.5?mix(vec3(.018,.045,.016),vec3(.075,.13,.038),v):mix(vec3(.06,.085,.04),vec3(.22,.26,.14),v);trans=.35;}
  else if(p.z<175.){float big=fbm(p.xz*.06,5),mid=fbm(p.xz*.6,4);float bl=n2(vec2(p.x*9.,p.z*3.2))*.6+n2(vec2(p.x*22.,p.z*7.))*.4;
   al=mix(vec3(.030,.078,.014),vec3(.105,.140,.026),smoothstep(.25,.75,big));al=mix(al,vec3(.21,.175,.055),.55*smoothstep(.5,.8,mid));al*=mix(1.,.30+1.4*bl,exp(-t*.010));trans=.5;
   // wild flowers
   float cl=smoothstep(.50,.66,fbm(p.xz*.13+31.,3));for(int k=0;k<3;k++){float g=3.6+float(k)*1.5;vec2 q=p.xz*g+float(k)*13.;vec2 i=floor(q),f=fract(q)-.5-(vec2(h1(i+2.),h1(i+6.))-.5)*.6;float r=h1(i+float(k)*3.);
    float m=smoothstep(.24,.12,length(f*vec2(1.,.55)))*step(.70,r)*cl*smoothstep(62.,28.,t)*(N<.5?.95:.35);vec3 fc=k==0?vec3(.62,.035,.03):k==1?vec3(.95,.93,.86):vec3(.95,.70,.12);al=mix(al,fc,m*.9);}
   if(p.z<96.){float d=abs(p.x-pathX(p.z));float w=1.55+.5*(fbm(p.xz*.8,4)-.5)+.35*(n2(vec2(p.x*.4,p.z*.33))-.5);pathM=1.-smoothstep(w-.55,w+.25,d+.35*(fbm(p.xz*vec2(3.,1.2),3)-.45));
    float st=fbm(p.xz*2.6,5);vec3 pc=mix(vec3(.40,.27,.12),vec3(.82,.63,.34),st);pc*=.82+.36*n2(p.xz*11.);pc=mix(pc,al,.45*exp(-d*d*9.)*smoothstep(.45,.7,mid));al=mix(al,pc,pathM);trans*=1.-pathM;}
  }else{float sl=smoothstep(.90,.55,n.y);float v=fbm(p.xz*.05,5);al=mix(vec3(.065,.125,.040),vec3(.16,.20,.07),v);al=mix(al,vec3(.27,.25,.22),sl*.85);
   float sn=smoothstep(70.,120.,p.y+18.*(v-.5)+20.*(n.y-.7));al=mix(al,vec3(.86,.90,.96),sn*smoothstep(560.,700.,p.z));}
  float sh=shadow(p+n*.06*(1.+t*.01),l);float df=max(dot(n,l),0.);float ao=.55+.45*n.y;if(id>.5)ao*=.75;
  float back=pow(max(dot(rd,starD),0.),8.);
  if(N<.5){float cs=smoothstep(.36,.62,fbm(p.xz*.011+vec2(5.,2.),4));cs=mix(.38,1.,p.z<100.?mix(1.,cs,.55):cs);
   c=al*(vec3(3.5,2.55,1.45)*df*sh*cs+vec3(.22,.34,.60)*ao+vec3(.25,.22,.12)*max(-n.y*.5+.5,0.));
   c+=al*trans*vec3(1.5,1.45,.5)*pow(max(dot(rd,l)*.5+.5,0.),2.)*sh*.75;
   float cg=exp(-pow(p.x/16.,2.))*smoothstep(48.,86.,p.z)*step(p.z,130.);
  }else{
   vec3 st=vec3(1.0,.80,.52);float rim=pow(1.-max(dot(n,-rd),0.),3.);
   float cg=exp(-pow(p.x/15.,2.))*smoothstep(35.,88.,p.z)*step(p.z,130.);
   al=mix(vec3(dot(al,vec3(.35,.5,.15))),al,mix(.45,1.,pathM));c=al*mix(vec3(.10,.24,.95),vec3(.30,.26,.30),pathM)*ao*.70;c+=al*mix(vec3(.26,.50,1.55),vec3(.7,.55,.35),pathM)*max(dot(n,normalize(vec3(-.4,.7,-.2))),0.)*.34;
   c+=al*st*df*sh*.25;c+=st*rim*(id>.5?.10:.05)*sh*.4;
   c+=pathM*vec3(1.,.60,.17)*(.008+.05*smoothstep(26.,88.,p.z))*(.25+1.2*al.r);}
  if(p.z<130.){if(N>.5)al=mix(al,mix(vec3(dot(al,vec3(.4,.5,.1))),al,.62)*.72,pathM);vec3 P=vec3(0.,12.5,83.);vec3 v=P-p;float D=length(v);v/=D;float q=max(dot(n,v)*.75+.25,0.);if(id>.5)q=max(dot(n,v)*.6+.4,0.);
   float ss=mix(.06,1.,shadow(p+n*.08,v));float at=1./(1.+D*D*(N<.5?.0042:.0030));vec3 W=N<.5?vec3(1.,.80,.48):vec3(1.,.68,.32);
   c+=al*W*q*ss*at*(N<.5?6.5:15.);
   float rm=pow(1.-max(dot(n,-rd),0.),2.5)*max(dot(v,rd)*.5+.5,0.);c+=W*rm*at*ss*(id>.5?.50:.05);}
  // aerial perspective and valley mist
  float fd=N<.5?.00095:.0012;float fg=1.-exp(-max(t-70.,0.)*fd);float mist=exp(-max(p.y+16.,0.)*.055)*smoothstep(110.,330.,t)*(.55+.45*fbm(p.xz*.012,4));
  vec3 fc=N<.5?mix(vec3(.30,.46,.72),vec3(.88,.72,.48),.10+.6*back):mix(vec3(.030,.068,.22),vec3(.50,.31,.12),.85*pow(back,5.));
  c=mix(c,fc,clamp(fg+mist*(N<.5?.55:.7),0.,.96));
 }
 vec3 g=starGlow(s);c+=g*(t<0.?1.:exp(-t*.0)*(t<150.?.28:.75));
 {vec3 L=starLight(s);c+=(t<0.||t>150.)?L:L*mix(.10,.42,smoothstep(-.50,-.37,s.y));} // in front of the hill only its glare remains
 // grade: soft shoulder, slight contrast and vignette
 c*=N<.5?.76:.90;c=mix(c,vec3(dot(c,vec3(.3,.6,.1))),-.12);c=max(c,0.);c=(c*(2.51*c+.03))/(c*(2.43*c+.59)+.14);
 c=pow(clamp(c,0.,1.),vec3(1./2.2));c=mix(c,c*c*(3.-2.*c),.25);c*=1.-.16*pow(length(s*vec2(.55,.75)),3.);
 o=vec4(c,1);}
