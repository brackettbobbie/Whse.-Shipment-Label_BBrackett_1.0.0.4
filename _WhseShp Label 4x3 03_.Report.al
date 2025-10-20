report 50144 "WhseShp Label 4x3 03"
{
    DefaultLayout = Word;
    WordLayout = 'layouts/WhseShp Label 4x3 03.docx';
    Caption = 'Warehouse Shipmednt QR Label 4x3 50144';
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    AdditionalSearchTerms = 'IWX,BG,Assembly QR Label 4x3 50144';

    dataset
    {
        dataitem("Warehouse Shipment Line"; "Warehouse Shipment Line")
        {
            //RequestFilterFields = "Item No.", "Lot No.", "Source No.", "Source Line No.";
            column(fldBarcodeItem; TempBarcodeItem.Image)
            {
            }
            column(fldBarcodeQty; TempBarcodeQty.Image)
            {
            }
            column(Item_No_; "Item No.")
            {
            }
            column(fldCrossRefNo; "Item No.")
            {
            }
            column(Qty__to_Ship; Format(abs("Qty. to Ship"), 0, 0))
            {
            }
            column(fldActualQty; MyQtyPrnt)
            {
            }
            column(Source_No_; "Source No.")
            {
            }
            column(LotNo; MyLotNo)
            {
            }
            column(LotNoQR; TempBarcodeLot.Image)
            {
            }
            dataitem(Item; Item)
            {
                DataItemLinkReference = "Warehouse Shipment Line";
                DataItemLink = "No."=field("Item No.");
                DataItemTableView = sorting("No.");

                column(Description; Description)
                {
                }
                column(Description_2; "Description 2")
                {
                }
            }
            dataitem("Sales Header"; "Sales Header")
            {
                DataItemLinkReference = "Warehouse Shipment Line";
                DataItemLink = "No."=field("Source No.");
                DataItemTableView = sorting("No.");

                column(fldBarcodeCustPO; TempBarcodeCustPO.Image)
                {
                }
                column(External_Document_No_; "External Document No.")
                {
                }
                dataitem("Item Reference"; "Item Reference")
                {
                    /*This dataitem acts like a query and returns the Customer Part Number and its QR Code which are used from the Customer dataitem*/
                    DataItemLinkReference = "Warehouse Shipment Line";
                    DataItemLink = "Item No."=field("Item No.");

                    column(CustPart; MyCustPart)
                    {
                    }
                    column(CustPartQR; TempBarcodeCustPart.Image)
                    {
                    }
                    trigger OnPreDataItem()
                    var
                        myInt: Integer;
                    begin
                        SetFilter("Item No.", "Warehouse Shipment Line"."Item No.");
                        SetFilter("Reference Type No.", "Sales Header"."Sell-to Customer No.");
                    end;
                    trigger OnAfterGetRecord()
                    var
                        myInt: Integer;
                    begin
                        MyCustPart:="Reference No.";
                        If StrLen(MyCustPart) = 0 then begin
                            MyCustPart:="Warehouse Shipment Line"."Item No.";
                        end;
                        cuBarcodeManager.GenerateQRBarcode(TempBarcodeCustPart, MyCustPart, iBarcodeDotSize);
                    end;
                    trigger OnPostDataItem()
                    var
                        myInt: Integer;
                    begin
                        MyCustPart:="Reference No.";
                        If StrLen(MyCustPart) = 0 then begin
                            MyCustPart:="Warehouse Shipment Line"."Item No.";
                        end;
                        cuBarcodeManager.GenerateQRBarcode(TempBarcodeCustPart, MyCustPart, iBarcodeDotSize);
                    end;
                }
                dataitem(Customer; Customer)
                {
                    DataItemLinkReference = "Sales Header";
                    DataItemLink = "No."=field("Sell-to Customer No.");
                    DataItemTableView = sorting("No.");

                    column(Name; Name)
                    {
                    }
                    column(CustomerPart; MyCustPart)
                    {
                    }
                    column(CustomerPartQR; TempBarcodeCustPart.Image)
                    {
                    }
                }
                trigger OnAfterGetRecord();
                begin
                    cuBarcodeManager.GenerateQRBarcode(TempBarcodeCustPO, "Sales Header"."External Document No.", iBarcodeDotSize);
                end;
            }
            trigger OnAfterGetRecord();
            begin
                TempWal:="Warehouse Shipment Line";
                if MyQtyPrnt = 0 then begin
                    MyQtyPrnt:=TempWal."Qty. to Ship";
                end;
                cuBarcodeManager.GenerateQRBarcode(TempBarcodeItem, TempWal."Item No.", iBarcodeDotSize);
                cuBarcodeManager.GenerateQRBarcode(TempBarcodeQty, Format(abs(MyQtyPrnt), 0, 0), iBarcodeDotSize);
                cuBarcodeManager.GenerateQRBarcode(TempBarcodeLot, MyLotNo, iBarcodeDotSize);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                group(options)
                {
                    Caption = 'Print Options';

                    /*
                                          field(fldiMultiplier; iBarcodeMultiplier)
                                          {
                                              Caption = 'Custom Barcode Width';
                                              ApplicationArea = All;
                                              ToolTip = 'Adjusts the width of the barcode';
                                              //MinValue = 6;
                                              Visible = false;
                                          }
                    */
                    field(fldQtyPrnt; MyQtyPrnt)
                    {
                        Caption = 'Qty. to Ship';
                        ApplicationArea = All;
                        ToolTip = 'The quantity to display on the label can be entered here and overrides the quantity on the Pick line. Leave it at 0 to use the value on the Pick line.';
                        Visible = true;
                    }
                    field(fldLotNo; MyLotNo)
                    {
                        Caption = 'Lot No';
                        ApplicationArea = All;
                        ToolTip = 'Lot Number muste be entered here.';
                        Visible = true;
                    }
                /*
                    field(fldCustNo; MyCustNo)
                    {
                        Caption = 'Customer ID';
                        ApplicationArea = All;
                        ToolTip = 'If this is Assemble to Order please enter the 6 digit Customer ID here.';
                        Visible = true;
                    }

                    */
                /*                     field(fldiBarcodeDotSize; iBarcodeDotSize)
                                          {
                                              Caption = 'Custom QR Code Size';
                                              ApplicationArea = All;
                                              ToolTip = 'Adjusts the size of the QR Code';
                                              Visible = false;
                                          }
                                           field(fldiBarcodeImagesize; iBarcodeImagesize)
                                          {
                                              Caption = 'Custom Barcode Image Size';
                                              ApplicationArea = All;
                                              ToolTip = 'Adjusts the dimensions of the the Data Matrix barcode';
                                          }
                    */
                }
            }
        }
        actions
        {
        }
    }
    labels
    {
    }
    trigger OnInitReport();
    begin
        iBarcodeDotSize:=2;
        MyTotPrnt:=1;
        MyQtyPrnt:="Warehouse Shipment Line"."Qty. to Ship";
        MyCustPart:='';
        MyCustNo:='';
        CLEAR(TempBarcodeItem);
        CLEAR(TempBarcodeLot);
        CLEAR(TempBarcodeQty);
        CLEAR(TempBarcodeCustPart);
    //Message(myString);
    end;
    /*
        trigger OnPreReport();
        begin

        end;
    */
    var myString: Text[1024];
    MyTotPrnt: Integer;
    MyQtyPrnt: Integer;
    MyCustPart: Code[20];
    MyCustNo: Code[20];
    MyItemNo: Code[20];
    MyLotNo: Code[20];
    TempWal: Record "Warehouse Shipment Line" temporary;
    TempSlsLn: Record "Sales Line" temporary;
    TempSlsHdr: Record "Sales Header" temporary;
    TempCust: Record "Customer" temporary;
    TempBarcodeItem: Record "IWX Barcode" temporary;
    TempBarcodeLot: Record "IWX Barcode" temporary;
    TempBarcodeQty: Record "IWX Barcode" temporary;
    TempBarcodeCustPart: Record "IWX Barcode" temporary;
    TempBarcodeCustPO: Record "IWX Barcode" temporary;
    cuBarcodeManager: Codeunit "IWX Library - Barcode Gen";
    Max_Weight_CaptionLbl: Label 'Max Weight:';
    iBarcodeDotSize: Integer;
    iBarcodeMultiplier: Integer;
    iBarcodeImagesize: enum "IWX Barcode Image Size";
}
