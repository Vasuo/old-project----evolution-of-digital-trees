uses graphABC;
var
    doo, po, map, treecod: array of array of array of integer;
var
    treeinf: array of array of integer;
var
    zcr, scr, pz, t, ss, hodc: integer;
var
    treecodfile: text;
procedure doop;
 begin
  for var j := 0 to 79 do
   begin
    for var i := 0 to 49 do
     begin
      for var n := 0 to 3 do
       begin
        doo[j][i][n] := map[j][i][n];
       end;
     end;
   end;
 end;
procedure pop;
 begin
  for var j := 0 to 79 do
   begin
    for var i := 0 to 49 do
     begin
      for var n := 0 to 3 do
       begin
        po[j][i][n] := map[j][i][n];
       end;
     end;
   end;
 end;
procedure draw;
 begin
  for var j := 0 to 79 do
   begin
    for var i := 0 to 49 do
     begin
      for var n := 0 to 3 do
       begin
        if not(doo[j][i][0]=po[j][i][0]) or not(doo[j][i][1]=po[j][i][1]) then
         begin
          if (map[j][i][0]>0) and (map[j][i][1]=0) then
           begin
            setPenWidth(8);
            setPenColor(RGB(treeinf[po[j][i][0]][2],treeinf[po[j][i][0]][3],treeinf[po[j][i][0]][4]));
            line(j*10+5,i*10+1,j*10+5,i*10+9);
            setPenWidth(1);
            setPenColor(clBlack);
           end;
          if (po[j][i][1]=1) or (po[j][i][1]=2) then
           begin
            setPenWidth(10);
            setPenColor(clWhite);
            line(j*10+5,i*10,j*10+5,i*10+10);
            setPenWidth(1);
            setPenColor(clBlack);
            
            setPenWidth(4);
            setPenColor(clBlack);
            line(j*10+5,i*10+1,j*10+5,i*10+9);
            setPenWidth(1);
            setPenColor(clBlack);
           end;
          if (po[j][i][0]=0) then
           begin
            setPenWidth(10);
            setPenColor(clWhite);
            line(j*10+5,i*10,j*10+5,i*10+10);
            setPenWidth(1);
            setPenColor(clBlack);
           end;
         end;
       end
     end;
   end;
  textout(0,0,hodc);
 end;
procedure tab(n: integer);
 begin
  if (n=VK_space) then
   begin
    pz := 1;  
   end;
  if (n=VK_enter) then
   begin
    pz := 0;  
   end;
   if (n=VK_q) then
   begin
    zcr := 0;  
   end;
   if (n=VK_w) then
   begin
    zcr := 400;  
   end;
   if (n=VK_e) then
   begin
    zcr := 200;  
   end;
   if (n=VK_t) then
   begin
    scr := 1;  
   end;
   if (n=VK_y) then
   begin
    scr := 2;  
   end;
   if (n=VK_u) then
   begin
    scr := 3;  
   end;
   if (n=VK_i) then
   begin
    scr := 10;  
   end;
   if (n=VK_o) then
   begin
    scr := 100;  
   end;
   if (n=VK_p) then
   begin
    scr := 1000;  
   end;
   if (n=VK_l) then
   begin
    scr := 10000;  
   end;
 end;
procedure klick(x,y,n: integer);
 begin
  for var j := 0 to 79 do
   begin
    for var i := 0 to 49 do
     begin
      if (x>j*10) and (x<j*10+10) and (y>i*10) and (y<i*10+10) then
       begin
        if (map[j][i][0]>0) then
         begin
          assign(treecodfile,'C:\Users\Аноним333\Desktop\pascal\текстовые файлы\деревья для эвалюции цифровых деревьев\новое дерево.txt');
          rewrite(treecodfile);
          for var a := 0 to 14 do
           begin
            for var b := 0 to 3 do
             begin
              writeln(treecodfile,treecod[map[j][i][0]][a][b]);
             end;
           end;
          close(treecodfile);
         end;
       end;
     end;
   end;
 end;
procedure m;
 begin
  setWindowSize(800,500);
  setLength(map,80);
  OnKeyDown := tab;
  OnMouseDown := klick;
  scr := 1;
  zcr := 0;
  for var j := 0 to 79 do
   begin
    setLength(map[j],50);  
    for var i := 0 to 49 do
     begin
      setLength(map[j][i],4);  
     end;
   end;
  setLength(doo,80);
  for var j := 0 to 79 do
   begin
    setLength(doo[j],50);  
    for var i := 0 to 49 do
     begin
      setLength(doo[j][i],4);  
     end;
   end;
  setLength(po,80);
  for var j := 0 to 79 do
   begin
    setLength(po[j],50);  
    for var i := 0 to 49 do
     begin
      setLength(po[j][i],4);  
     end;
   end;
  setLength(treecod,500);
  for var j := 0 to 499 do
   begin
    setLength(treecod[j],15);  
    for var i := 0 to 14 do
     begin
      setLength(treecod[j][i],4);  
     end;
   end;
  setLength(treeinf,500);
  for var j := 0 to 499 do
   begin
    setLength(treeinf[j],7);  
   end;
 end;
function newtree(tt: integer): integer;
var
    r, k: integer;
 begin
  repeat
   k := k+1;  
   if (k>499) then
    begin
     k := 1;  
    end;
  until treeinf[k][0]<1; 
  result := k;
  treeinf[k][2] := random(0,255);
  treeinf[k][3] := random(0,255);
  treeinf[k][4] := random(0,255);
  treeinf[k][0] := 300;
  treeinf[k][6] := treeinf[tt][6];
  for var j := 1 to 14 do
   begin
    for var i := 0 to 3 do
     begin
      treecod[k][j][i] := treecod[tt][j][i];  
     end;
   end;
  treecod[k][0][0] := treecod[tt][0][0];
  treecod[k][0][1] := treecod[tt][0][1];
  treecod[k][0][2] := treecod[tt][0][2];
  treecod[k][0][3] := treecod[tt][0][3];
  r := random(1,2);
  if (r=1) then
   begin
    treecod[k][random(0,14)][random(0,3)] := random(0,29);  
   end;
  r := random(1,3);
  if (r=1) then
   begin
    treeinf[k][6] := random(60,80);  
   end;
 end;
procedure hod1;
 begin
  for var j := 0 to 79 do
   begin
    ss := 3;
    for var i := 0 to 49 do
     begin
      if (map[j][i][0]>0) then
       begin
        if (map[j][i][1]=0) or (map[j][i][1]=2) then
         begin
          treeinf[map[j][i][0]][0] := treeinf[map[j][i][0]][0]+((50-i)*ss); 
         end;
        if (map[j][i][1]=1)  then
         begin
          map[j][i][2] := map[j][i][2]+((50-i)*ss);
         end;
        ss := ss-1;
        if (ss<0) then
         begin
          ss := 0;  
         end;
       end;
     end;
   end;
 end;
procedure hod2;
 begin
  for var j := 0 to 79 do
   begin
    for var i := 0 to 49 do
     begin
      if (map[j][i][0]>0) then
       begin
        treeinf[map[j][i][0]][0] := treeinf[map[j][i][0]][0]-7;
        if (map[j][i][1]=2) then
         begin
          treeinf[map[j][i][0]][0] := treeinf[map[j][i][0]][0]-10;    
         end;
        if (treeinf[map[j][i][0]][0]<1) then
         begin
          treeinf[map[j][i][0]][5] := 1;  
         end;
       end;
     end;
   end; 
  for var j := 1 to 499 do
   begin
    if (treeinf[j][0]>0) then
     begin
      treeinf[j][1] := treeinf[j][1]+1;
      if (treeinf[j][1]>treeinf[j][6]) then
       begin
        treeinf[j][5] := 1;
        sleep(100000);
       end;
     end;
   end;
 end;
procedure hod3;
var
    yc: integer;
 begin
  for var j := 0 to 79 do
   begin
    for var i := 0 to 49 do
     begin
      if (map[j][i][0]>0) and ((map[j][i][1]=0) or (map[j][i][1]=2)) and (treeinf[map[j][i][0]][5]=1) then
       begin
        for var n := 0 to 3 do
         begin
          map[j][i][n] := 0;  
         end;
       end;
      if (map[j][i][0]>0) and (map[j][i][1]=1) and (treeinf[map[j][i][0]][5]=1) then
       begin
        map[j][i][2] := 0;
        map[j][i][3] := 0;
        map[j][i][1] := 2;
        map[j][i][0] := newtree(map[j][i][0]);
       end;
     end;
   end; 
  for var j := 1 to 499 do
   begin
    if (treeinf[j][5]=1) then
     begin
      for var i := 0 to 6 do
       begin
        treeinf[j][i] := 0;  
       end;
      for var i := 0 to 14 do
       begin
        treecod[j][i][0] := 0; 
        treecod[j][i][1] := 0;
        treecod[j][i][2] := 0;
        treecod[j][i][3] := 0;
       end;
     end;
   end;
 end;
procedure hod4;
var
    ys, ysc: integer;
 begin
  for var j := 0 to 79 do
   begin
    for var i := 0 to 49 do
     begin
      ysc := 49-i;
      for var k := 0 to 0 do
        begin
         if (map[j][ysc][0]>0) and (map[j][ysc][1]=2) then
          begin
           if not(ysc=49) and (map[j][ysc+1][0]=0)  then
            begin
             map[j][ysc+1][0] := map[j][ysc][0];
             map[j][ysc+1][1] := 2;
             map[j][ysc][0] := 0;
             map[j][ysc][1] := 0;
             ys := ysc+1;
             ysc := ysc+1;
            end;
           if (ys=49) then
            begin
             map[j][49][1] := 1;
             map[j][49][2] := 8;
             map[j][49][3] := 0;
            end;
          end;
        end;
     end;
   end; 
 end;
procedure hod5;
var
    xn, yn: integer;
 begin
  for var j := 0 to 79 do
   begin
    for var i := 0 to 49 do
     begin
      if (map[j][i][0]>0) and (map[j][i][1]=1) then
       begin
        if (map[j][i][2]>8) then
         begin
          for var n := 0 to 3 do
           begin
            if (treecod[map[j][i][0]][map[j][i][3]][n]<15) then
             begin
              case n of
               0:
                begin
                 xn := j;
                 yn := i-1;
                end;
               1:
                begin
                 xn := j+1;
                 yn := i;
                end;
               2:
                begin
                 xn := j;
                 yn := i+1;
                end;
               3:
                begin
                 xn := j-1;
                 yn := i;
                end;
              end;
              if (yn>49) then
               begin
                yn := 49;  
               end;
              if (yn<0) then
               begin
                yn := 0;  
               end;
              if (xn>79) then
               begin
                xn := xn-80;  
               end;
              if (xn<0) then
               begin
                xn := 80+xn;  
               end;
              if (map[xn][yn][0]=0) then
               begin
                map[xn][yn][0] := map[j][i][0];
                map[xn][yn][1] := 1;
                map[xn][yn][3] := treecod[map[j][i][0]][map[j][i][3]][n];
               end;
             end;
           end;
          map[j][i][2] := 0;
          map[j][i][1] := 0;
          map[j][i][3] := 0;
         end;
       end;
     end;
   end;   
 end;
procedure hod;
 begin
  hodc := hodc+1;
  hod1;
  hod2;
  hod3;
  hod4;
  hod5;
 end;
procedure inf;
 begin
  for var j := 1 to 1 do
   begin
    t := newtree(0);
    map[j*20][47][0] := t;
    treeinf[t][0] := 1000000000;
    treeinf[t][6] := 80;
    assign(treecodfile,'C:\Users\Vasuo\Desktop\архив\эвалюция цифровых деревьев\гены деревьев\трёхузорчатник.txt');
    reset(treecodfile);
    for var i := 0 to 14 do
     begin
      for var n := 0 to 3 do
       begin
        read(treecodfile, treecod[t][i][n]);
       end;
     end;
     close(treecodfile);
    map[j*20][47][1] := 2;
    map[j*20][47][3] := 0;
   end;
 end;
begin
 m;
 setPenWidth(1);
 setPenColor(clBlack);
 doop;
 inf;
 pop;
 draw;
 repeat
  doop;
  for var abc := 0 to (scr-1) do
   begin
    hod;
   end;
  pop;
  draw;
  repeat
    
  until pz=0;
  sleep(zcr);
 until 2>3;
end.