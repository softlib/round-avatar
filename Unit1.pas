unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm1 = class(TForm)
    Image1: TImage;
    Image2: TImage;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation
  uses jpeg;
{$R *.dfm}

function CutCircleHeaderImage(const orginalImageFile:string;ARectCoord:string):string;
var
  bmp:TBitmap;
  Rhandle:HRGN;
  R:TRect;
  jpg:TJPEGImage;
  vImg:TImage;
  CutRect:TRect;
  CoordList:TArray<string>;
begin
//截取圆形头像
 //curCoord:='70,21,203,21,203,158,70,158';
  vImg:=TImage.Create(nil);
  jpg:=TJPEGImage.Create;
  jpg.LoadFromFile(orginalImageFile);
  vImg.Picture.Graphic:=jpg;
  vImg.AutoSize := true;
  R := vImg.ClientRect;
  bmp := TBitmap.Create;
  bmp.Assign(vImg.Picture.Graphic);
  CoordList:=ARectCoord.Split([',']);
  Rhandle:=CreateRoundRectRgn(0,0,StrToInt(CoordList[2])-StrToInt(CoordList[0])
    ,StrToInt(CoordList[5])-StrToInt(CoordList[1])
    ,StrToInt(CoordList[2])-StrToInt(CoordList[0])
    ,StrToInt(CoordList[5])-StrToInt(CoordList[1])
    );


  vImg.Picture.Assign(nil);
  vImg.AutoSize := false;
  vImg.Stretch := false;
  R.Left:=0;R.Top:=0;
  vImg.Height := StrToInt(CoordList[5])-StrToInt(CoordList[1]);
  vImg.Width := StrToInt(CoordList[2])-StrToInt(CoordList[0]);

  vImg.Canvas.Brush.Color:=clRed;
  //Image2.Canvas.FillRect(Image2.ClientRect);
  vImg.Canvas.FillRect(Rect(0,0,StrToInt(CoordList[2])-StrToInt(CoordList[0])
   ,StrToInt(CoordList[5])-StrToInt(CoordList[1])));

  SelectclipRgn(vImg.Canvas.Handle,rHandle);
  vImg.Canvas.Draw(-StrToInt(CoordList[0]),-StrToInt(CoordList[1]),bmp);  //起点
  deleteObject(Rhandle);
  vImg.Canvas.Brush.Style := bsClear;
  vImg.Picture.Bitmap.TransparentColor := clRed; //背景透明色为红色
  vImg.Picture.Bitmap.Transparent      := True;
  vImg.Transparent:=True;

  vImg.Picture.SaveToFile('head.bmp');

  jpg.Free;
  vImg.Free;
  bmp.Free;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
//调用
 { CutCircleHeaderImage('C:\Users\Administrator\Desktop\取坐标\demo1\Win32\Debug\yang.jpg'
    ,'70,91,192,91,192,201,70,201');
  }


  {CutCircleHeaderImage('C:\Users\Administrator\Desktop\取坐标\demo1\Win32\Debug\yang.jpg'
    ,'0,0,255,0,255,253,0,253');
  }

  exit;

end;


end.
