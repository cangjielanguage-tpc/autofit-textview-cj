/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package autofittextview

import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.base.LengthProp

@Component
public class AutofitTextView {
    @State var model: Model = Model()

    func build() {
            Text(this.model.content)
                .fontSize(this.model.textSize)
                .minFontSize(this.model.minTextSize)
                .maxFontSize(this.model.maxTextSize)
                .maxLines(this.model.maxLines)
                .textAlign(TextAlign.Center)
                .backgroundColor(this.model.backgroundColor)
                .textOverflow(this.model.overFlow)
                .width(this.model.width)
    }
}

@Observed
public class Model {
    @Publish var textSize: Float64= 20.0
    @Publish var minTextSize: Float64= 10.0
    @Publish var maxTextSize: Float64= 40.0
    @Publish var maxLines: Int32= 1
    @Publish var content: String= '123'
    @Publish var width: Length= 100.percent
    @Publish var isEnabled: Bool= true
    @Publish var precision: Int64= 10
    @Publish var mMaxTextSize: Float64= 40.0
    @Publish var mMinTextSize: Float64= 20.0
    @Publish var backgroundColor: UInt32= 0XFFFFFF
    @Publish var overFlow: TextOverflow = TextOverflow.Clip

    public func setTextSize(size: Float64, unit!: Int64 = TypedValue.UNDEFINED): Model {
      if (unit == TypedValue.UNDEFINED) {
        this.textSize = size
      } else if (unit == TypedValue.COMPLEX_UNIT_PX) {
        this.textSize = size.px.value
      } else if (unit == TypedValue.COMPLEX_UNIT_FP) {
        this.textSize = size.fp.value
      }
      return this
    }

    public func setMaxLines(lines: Int32): Model {
      this.maxLines = lines
      return this
    }

    public func setBackgroundColor(color: UInt32): Model{
      this.backgroundColor = color
      return this
    }

    public func setTextOverflow(flow: TextOverflow): Model{
      this.overFlow = flow
      return this
    }

    public func setText(text: String): Model {
      this.content = text
      return this
    }

    public func setWidth(width: Length): Model{
      this.width = width
      return this
    }

    public func isSizeToFit(): Bool {
      return this.isEnabled;
    }

    public func setSizeToFit(sizeToFit : Bool): Model {
      this.isEnabled = sizeToFit;
      return this
    }

    public func getMaxTextSize(): Float64 {
      return this.mMaxTextSize
    }

    public func setMaxTextSize(maxSize: Float64, unit!: Int64 = TypedValue.UNDEFINED): Model {
      this.mMaxTextSize = maxSize
      if (!unit == TypedValue.UNDEFINED) {
        this.maxTextSize = maxSize
      } else if (unit == TypedValue.COMPLEX_UNIT_PX) {
        this.maxTextSize = maxSize.px.value
      } else if (unit == TypedValue.COMPLEX_UNIT_FP) {
        this.maxTextSize = maxSize.fp.value
      }
      return this
    }

    public func getMinTextSize(): Float64{
      return this.mMinTextSize
    }

    public func setMinTextSize(minSize: Float64, unit!: Int64 = TypedValue.UNDEFINED): Model {
      this.mMinTextSize = minSize
      if (unit == TypedValue.UNDEFINED) {
        this.minTextSize = minSize
      } else if (unit == TypedValue.COMPLEX_UNIT_PX) {
        this.minTextSize = minSize.px.value
      } else if (unit == TypedValue.COMPLEX_UNIT_FP) {
        this.minTextSize = minSize.fp.value
      }
      return this
    }

    public func getPrecision(): Int64 {
      return this.precision
    }

    public func getTextSize(): Float64 {
      return this.textSize
    }

    public func setPrecision(precision: Int64): Model {
      this.precision = precision
      return this
    }

    public func onTextSizeChange(textSize: Int64, oldTextSize: Int64) {
      // do nothing
    }
}