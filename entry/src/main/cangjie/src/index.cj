/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry

import ohos.base.LengthProp
internal import ohos.component.Column
internal import ohos.component.Row
internal import ohos.component.Button
internal import ohos.component.Text
internal import ohos.component.CustomView
internal import ohos.component.CJEntry
internal import ohos.component.loadNativeView
internal import ohos.state_manage.SubscriberManager
internal import ohos.state_manage.ObservedProperty
internal import ohos.state_manage.LocalStorage
import ohos.base.*
import ohos.component.*
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
import autofittextview.*
import ohos.state_manage.*
import ohos.state_macro_manage.*

@Entry
@Component
class EntryView {
    @State
    var message: String= "Hello Cangjie"
    @State
    var model: Model= Model()
    @State
    var model1: Model= Model()
    @State
    var mWidth: Length= 100.percent
    @State
    var historyInput: String= "This is an example"
    @State
    var normalContent: String= ''
    @State
    var content: String= ''

    protected override func aboutToAppear() {
        this.model.setWidth(this.mWidth)
        this.model.setText(this.historyInput)
        this.model.setMaxLines(2)
        this.model.setTextSize(22.0, unit: TypedValue.COMPLEX_UNIT_PX)
        this.model.setMinTextSize(16.0)
        this.model.setMaxTextSize(50.0)
        this.model.setTextOverflow(TextOverflow.None)

        this.model1.setWidth(this.mWidth)
        this.model1.setText(this.historyInput)
        this.model1.setMaxLines(2)
        this.model1.setTextSize(22.0, unit: TypedValue.COMPLEX_UNIT_FP)
        this.model1.setMinTextSize(16.0)
        this.model1.setMaxTextSize(40.0)
        this.model1.setBackgroundColor(0XD1C9C9)
        this.model1.setTextOverflow(TextOverflow.Ellipsis)

        message = "MaxTextSize: "
        return

    }

    func build() {
        Row {
            Column {
              TextInput(placeholder: '请输入...', text: this.historyInput)
//                .type(TextInputType.Normal)
                .placeholderColor(Color.GRAY)
                .fontColor(Color.BLACK)
                .enterKeyType(EnterKeyType.EntrySearch)
                .caretColor(Color.GREEN)
                .height(60)
                .padding(10)
                .fontSize(20)
                .borderRadius(12)
                .borderColor(0xc8bebe)
                .borderWidth(2)
                .onChange({content: String =>
                  this.historyInput = content
                  this.model.setText(content)
                  this.model1.setText(content)
                  this.normalContent = content
                });

              Text('Autofit:').fontSize(20).margin(top: 20);

              AutofitTextView(model: this.model);

              AutofitTextView(model: this.model1);

              Text('Normal:').fontSize(20).margin(top: 20);

              Text(this.historyInput).fontSize(16).margin(top: 10)
                .maxLines(2).textOverflow(TextOverflow.Ellipsis);

              Text("${this.model.getTextSize()}").fontSize(20).margin(top: 20);
              Text("${this.model1.getTextSize()}").fontSize(20).margin(top: 20);

                }.width(100.percent)
        }.height(100.percent)

    }
}