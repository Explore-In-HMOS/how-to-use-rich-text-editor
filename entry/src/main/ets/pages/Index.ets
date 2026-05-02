import { promptAction} from '@kit.ArkUI';

interface DrawingPoint {
  x: number;
  y: number;
  color: string;
  size: number;
}

interface ColorOption {
  name: string;
  code: string;
}

@Entry
@Component
struct QuickNoteEditor {
  private settings: RenderingContextSettings = new RenderingContextSettings(true);
  private canvasContext: CanvasRenderingContext2D = new CanvasRenderingContext2D(this.settings);
  private richEditorController: RichEditorController = new RichEditorController();
  private xComponentController: XComponentController = new XComponentController();
  private scroller: Scroller = new Scroller();

  @State private isDrawingMode: boolean = false;
  @State private currentColor: string = '#FF6B6B';
  @State private currentBrushSize: number = 4;
  @State private drawingPoints: DrawingPoint[] = [];
  @State private selectedText: string = '';
  @State private isSecureMode: boolean = false;
  @State private canvasReady: boolean = false;
  @State private isBoldActive: boolean = false;
  @State private isItalicActive: boolean = false;
  @State private isUnderlineActive: boolean = false;

  private colors: ColorOption[] = [
    { name: 'Red', code: '#FF6B6B' },
    { name: 'Blue', code: '#4A90E2' },
    { name: 'Green', code: '#6BCB77' },
    { name: 'Yellow', code: '#FFD93D' },
    { name: 'Purple', code: '#9B59B6' },
    { name: 'White', code: '#FFFFFF' }
  ];

  private brushSizes: number[] = [2, 4, 6, 8, 10];

  private onCanvasReady = (): void => {
    this.canvasReady = true;
    this.clearCanvas();
  };

  private clearCanvas(): void {
    if (this.canvasReady && this.canvasContext) {
      const gradient = this.canvasContext.createLinearGradient(0, 0, 280, 200);
      gradient.addColorStop(0, '#1A1A2E');
      gradient.addColorStop(1, '#16213E');
      this.canvasContext.fillStyle = gradient;
      this.canvasContext.fillRect(0, 0, 280, 200);
      this.redrawPaths();
    }
  };

  private redrawPaths(): void {
    if (!this.canvasReady || !this.canvasContext) {
      return;
    }

    for (const point of this.drawingPoints) {
      this.canvasContext.beginPath();
      this.canvasContext.arc(point.x, point.y, point.size / 2, 0, 2 * Math.PI);
      this.canvasContext.fillStyle = point.color;
      this.canvasContext.fill();
    }
  }

  private handleCanvasTouchMove = (event: TouchEvent): void => {
    if (!this.isDrawingMode || !this.canvasReady || !this.canvasContext) {
      return;
    }

    const touch = event.touches[0];
    const x = touch.x;
    const y = touch.y;

    this.canvasContext.beginPath();
    this.canvasContext.arc(x, y, this.currentBrushSize / 2, 0, 2 * Math.PI);
    this.canvasContext.fillStyle = this.currentColor;
    this.canvasContext.fill();

    const newPoint: DrawingPoint = {
      x: x,
      y: y,
      color: this.currentColor,
      size: this.currentBrushSize
    };
    this.drawingPoints = [...this.drawingPoints, newPoint];
  };

  private addPathToCanvas(): void {
    if (!this.canvasReady || !this.canvasContext) {
      return;
    }

    const path2D = new Path2D();
    path2D.moveTo(50, 50);
    path2D.quadraticCurveTo(100, 20, 150, 50);
    path2D.quadraticCurveTo(200, 80, 250, 50);
    this.canvasContext.strokeStyle = '#FF6B6B';
    this.canvasContext.lineWidth = 3;
    this.canvasContext.stroke(path2D);
  }

  private handleCut = (): void => {
    promptAction.openToast({ message: 'Text cut to clipboard', duration: 1000 });
  };

  private getSelectedText = (): void => {
    const selection: RichEditorSelection = this.richEditorController.getSelection();
    if (selection && selection.selection) {
      const start: number = selection.selection[0];
      const end: number = selection.selection[1];
      this.selectedText = `Range: ${start}-${end}`;
      promptAction.openToast({ message: `Selected: ${start} to ${end}`, duration: 1000 });
    }
  };

  private setTextSelection = (start: number, end: number): void => {
    this.richEditorController.setSelection(start, end);
  };

  private startImageAnalysis = (): void => {
    const config: ImageAnalyzerConfig = {
      types: [ImageAnalyzerType.SUBJECT, ImageAnalyzerType.TEXT]
    };
    this.xComponentController.startImageAnalyzer(config);
    promptAction.openToast({ message: 'Analyzer started', duration: 1000 });
  };

  private toggleSecureMode = (): void => {
    this.isSecureMode = !this.isSecureMode;
    promptAction.openToast({
      message: this.isSecureMode ? 'Secure: ON' : 'Secure: OFF',
      duration: 1000
    });
  };

  private toggleDrawingMode = (): void => {
    this.isDrawingMode = !this.isDrawingMode;
    this.scroller.scrollTo({ xOffset: 0, yOffset: 0 });
  };

  private saveNote = (): void => {
    promptAction.openToast({ message: 'Note saved!', duration: 1500 });
  };

  private setBold = (): void => {
    this.isBoldActive = !this.isBoldActive;
    this.richEditorController.setTypingStyle({
      fontWeight: this.isBoldActive ? FontWeight.Bold : FontWeight.Normal
    });
  };

  private setItalic = (): void => {
    this.isItalicActive = !this.isItalicActive;
    this.richEditorController.setTypingStyle({
      fontStyle: this.isItalicActive ? FontStyle.Italic : FontStyle.Normal
    });
  };

  private setUnderline = (): void => {
    this.isUnderlineActive = !this.isUnderlineActive;
    this.richEditorController.setTypingStyle({
      decoration: {
        type: this.isUnderlineActive ? TextDecorationType.Underline : TextDecorationType.None,
        color: Color.White
      }
    });
  };

  private setColor = (colorCode: string): void => {
    this.richEditorController.setTypingStyle({
      fontColor: colorCode
    });
  };

  build() {
    Stack() {
      Circle()
        .width('100%')
        .height('100%')
        .fill('#1A1A2E')

      Scroll(this.scroller) {
        Column() {
          Row() {
            Stack() {
              Circle()
                .width(48)
                .height(48)
                .fill(this.isDrawingMode ? '#FF6B6B' : '#4A90E2')
                .opacity(0.2)
              Text(this.isDrawingMode ? '✏️' : '📝')
                .fontSize(24)
            }
            .onClick(() => this.toggleDrawingMode())

            Text('Quick Note')
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor(Color.White)
              .layoutWeight(1)
              .textAlign(TextAlign.Center)

            Stack() {
              Circle()
                .width(48)
                .height(48)
                .fill('#4A90E2')
                .opacity(0.2)
              Text('💾')
                .fontSize(20)
            }
            .onClick(() => this.saveNote())
          }
          .width('100%')
          .padding({ left: 12, right: 12, top: 16, bottom: 8 })

          Text(this.isDrawingMode ? 'Drawing Mode' : 'Writing Mode')
            .fontSize(12)
            .fontColor(this.isDrawingMode ? '#FF6B6B' : '#4A90E2')
            .letterSpacing(2)
            .margin({ bottom: 16 })

          if (this.isDrawingMode) {
            Column() {
              Canvas(this.canvasContext)
                .width('100%')
                .height(220)
                .borderRadius(24)
                .backgroundColor('#0F0F1A')
                .onReady(this.onCanvasReady)
                .onTouch((event: TouchEvent) => {
                  this.handleCanvasTouchMove(event);
                })
                .margin({ bottom: 16 })

              Text('Colors')
                .fontSize(11)
                .fontColor('rgba(255,255,255,0.5)')
                .margin({ bottom: 8 })
                .alignSelf(ItemAlign.Start)

              Row() {
                ForEach(this.colors, (item: ColorOption) => {
                  Stack() {
                    Circle()
                      .width(32)
                      .height(32)
                      .fill(item.code)
                    if (this.currentColor === item.code) {
                      Circle()
                        .width(38)
                        .height(38)
                        .stroke(Color.White)
                        .strokeWidth(2)
                        .fill(Color.Transparent)
                    }
                  }
                  .onClick(() => {
                    this.currentColor = item.code;
                  })
                }, (item: ColorOption) => item.name)
              }
              .margin({ bottom: 16 })

              Text('Brush Size')
                .fontSize(11)
                .fontColor('rgba(255,255,255,0.5)')
                .margin({ bottom: 8 })
                .alignSelf(ItemAlign.Start)

              Row() {
                ForEach(this.brushSizes, (size: number) => {
                  Circle()
                    .width(size * 2 + 12)
                    .height(size * 2 + 12)
                    .fill(this.currentBrushSize === size ? '#4A90E2' : 'rgba(255,255,255,0.2)')
                    .onClick(() => {
                      this.currentBrushSize = size;
                    })
                }, (size: number) => size.toString())
              }
              .margin({ bottom: 16 })

              Row({ space: 16 }) {
                Button('Clear Canvas')
                  .fontSize(12)
                  .height(36)
                  .layoutWeight(1)
                  .backgroundColor('rgba(255,255,255,0.1)')
                  .borderRadius(18)
                  .onClick(() => {
                    this.drawingPoints = [];
                    this.clearCanvas();
                  })

                Button('Add Path')
                  .fontSize(12)
                  .height(36)
                  .layoutWeight(1)
                  .backgroundColor('#4A90E2')
                  .borderRadius(18)
                  .onClick(() => {
                    this.addPathToCanvas();
                  })
              }
            }
            .padding(16)
            .backgroundColor('rgba(255,255,255,0.03)')
            .borderRadius(28)
            .margin({ bottom: 16 })
          } else {
            Column() {
              RichEditor({
                controller: this.richEditorController
              })
                .width('100%')
                .height(200)
                .backgroundColor('rgba(255,255,255,0.03)')
                .borderRadius(24)
                .padding(12)
                .onCut(() => {
                  this.handleCut();
                })
                .margin({ bottom: 16 })

              Text('Format')
                .fontSize(11)
                .fontColor('rgba(255,255,255,0.5)')
                .margin({ bottom: 8 })
                .alignSelf(ItemAlign.Start)

              Row({ space: 12 }) {
                Stack() {
                  Circle()
                    .width(44)
                    .height(44)
                    .fill(this.isBoldActive ? '#4A90E2' : 'rgba(255,255,255,0.1)')
                  Text('B')
                    .fontSize(18)
                    .fontWeight(FontWeight.Bold)
                    .fontColor(Color.White)
                }
                .onClick(() => {
                  this.setBold();
                })

                Stack() {
                  Circle()
                    .width(44)
                    .height(44)
                    .fill(this.isItalicActive ? '#4A90E2' : 'rgba(255,255,255,0.1)')
                  Text('I')
                    .fontSize(18)
                    .fontStyle(FontStyle.Italic)
                    .fontColor(Color.White)
                }
                .onClick(() => {
                  this.setItalic();
                })

                Stack() {
                  Circle()
                    .width(44)
                    .height(44)
                    .fill(this.isUnderlineActive ? '#4A90E2' : 'rgba(255,255,255,0.1)')
                  Text('U')
                    .fontSize(18)
                    .fontColor(Color.White)
                }
                .onClick(() => {
                  this.setUnderline();
                })
              }
              .margin({ bottom: 16 })

              Text('Text Color')
                .fontSize(11)
                .fontColor('rgba(255,255,255,0.5)')
                .margin({ bottom: 8 })
                .alignSelf(ItemAlign.Start)

              Row() {
                ForEach(this.colors, (item: ColorOption) => {
                  Circle()
                    .width(32)
                    .height(32)
                    .fill(item.code)
                    .onClick(() => {
                      this.setColor(item.code);
                    })
                }, (item: ColorOption) => item.name)
              }
              .margin({ bottom: 16 })

              Row({ space: 12 }) {
                Button('Get Selection')
                  .fontSize(11)
                  .height(36)
                  .layoutWeight(1)
                  .backgroundColor('rgba(255,255,255,0.1)')
                  .borderRadius(18)
                  .onClick(() => {
                    this.getSelectedText();
                  })

                Button('Set Selection')
                  .fontSize(11)
                  .height(36)
                  .layoutWeight(1)
                  .backgroundColor('rgba(255,255,255,0.1)')
                  .borderRadius(18)
                  .onClick(() => {
                    this.setTextSelection(0, 5);
                  })
              }

              if (this.selectedText) {
                Text(this.selectedText)
                  .fontSize(10)
                  .fontColor('rgba(255,255,255,0.4)')
                  .margin({ top: 12 })
              }
            }
            .padding(16)
            .backgroundColor('rgba(255,255,255,0.03)')
            .borderRadius(28)
            .margin({ bottom: 16 })
          }

          Column() {
            Text('Embedded Surface')
              .fontSize(11)
              .fontColor('rgba(255,255,255,0.5)')
              .margin({ bottom: 8 })
              .alignSelf(ItemAlign.Start)

            XComponent({
              id: 'embeddedSurface',
              type: XComponentType.SURFACE,
              controller: this.xComponentController
            })
              .width('100%')
              .height(56)
              .borderRadius(28)
              .backgroundColor('#0F0F1A')
              .margin({ bottom: 12 })

            Row({ space: 12 }) {
              Button('Start Analyzer')
                .fontSize(12)
                .height(40)
                .layoutWeight(1)
                .backgroundColor('#9B59B6')
                .borderRadius(20)
                .onClick(() => {
                  this.startImageAnalysis();
                })

              Button(this.isSecureMode ? '🔒 Secure' : '🔓 Secure')
                .fontSize(12)
                .height(40)
                .layoutWeight(1)
                .backgroundColor('rgba(255,255,255,0.1)')
                .borderRadius(20)
                .onClick(() => {
                  this.toggleSecureMode();
                })
            }
          }
          .padding(16)
          .backgroundColor('rgba(255,255,255,0.03)')
          .borderRadius(28)
          .margin({ bottom: 16 })
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 8, bottom: 24 })
      }
      .scrollBar(BarState.Off)
      .edgeEffect(EdgeEffect.Spring)
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#1A1A2E')
  }
}