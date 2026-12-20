classdef TichPhan < matlab.apps.AppBase
    % Giao dien va callback rieng cua phan Tich phan.
    properties (Access = public)
        UIFigure matlab.ui.Figure
        TabGroup matlab.ui.container.TabGroup
        TPTab matlab.ui.container.Tab
        TPNguonLabel matlab.ui.control.Label
        TPNguonDropDown matlab.ui.control.DropDown
        TPPhuongPhapLabel matlab.ui.control.Label
        TPPhuongPhapDropDown matlab.ui.control.DropDown
        TPHamPanel matlab.ui.container.Panel
        TPBieuThucLabel matlab.ui.control.Label
        TPBieuThucEditField matlab.ui.control.EditField
        TPCanALabel matlab.ui.control.Label
        TPCanAEditField matlab.ui.control.NumericEditField
        TPCanBLabel matlab.ui.control.Label
        TPCanBEditField matlab.ui.control.NumericEditField
        TPNLabel matlab.ui.control.Label
        TPNEditField matlab.ui.control.NumericEditField
        TPHuongDanLabel matlab.ui.control.Label
        TPBangPanel matlab.ui.container.Panel
        TPBangDuLieu matlab.ui.control.Table
        TPThemDongButton matlab.ui.control.Button
        TPXoaDongButton matlab.ui.control.Button
        TPDieuKienLabel matlab.ui.control.Label
        TPKetQuaLabel matlab.ui.control.Label
        TPKetQuaEditField matlab.ui.control.EditField
        TPTinhButton matlab.ui.control.Button
        TPDatLaiButton matlab.ui.control.Button
        TPUIAxes matlab.ui.control.UIAxes
        TPThongTinLabel matlab.ui.control.Label
        TPTrangThaiLabel matlab.ui.control.Label
    end

    methods (Access = private)
        function TPUpdateMode(app)
            laHam = strcmp(app.TPNguonDropDown.Value,'ham');
            if laHam
                app.TPHamPanel.Visible = 'on'; app.TPBangPanel.Visible = 'off';
            else
                app.TPHamPanel.Visible = 'off'; app.TPBangPanel.Visible = 'on';
            end
            switch app.TPPhuongPhapDropDown.Value
                case 'hinhthang'
                    app.TPDieuKienLabel.Text = 'N là số khoảng; hình thang dùng được lưới không đều.';
                case 'simpson13'
                    app.TPDieuKienLabel.Text = 'Simpson 1/3: lưới đều, N chẵn (ít nhất 2 khoảng).';
                case 'simpson38'
                    app.TPDieuKienLabel.Text = 'Simpson 3/8: lưới đều, N chia hết cho 3.';
            end
        end

        function TPClearResult(app, thongBao)
            app.TPKetQuaEditField.Value = '';
            app.TPThongTinLabel.Text = 'Kết quả là tích phân có dấu.';
            cla(app.TPUIAxes);
            app.TPTrangThaiLabel.Text = thongBao;
            app.TPTrangThaiLabel.FontColor = [0.18 0.18 0.18];
        end
    end

    methods (Access = private)
        function TPNguonChanged(app, event)
            TPUpdateMode(app);
            TPClearResult(app,'Đã đổi nguồn dữ liệu. Nhấn Tính để cập nhật.');
        end

        function TPPhuongPhapChanged(app, event)
            TPUpdateMode(app);
            TPClearResult(app,'Đã đổi phương pháp. Nhấn Tính để cập nhật.');
        end

        function TPInputChanged(app, event)
            TPClearResult(app,'Dữ liệu đã đổi. Nhấn Tính để cập nhật.');
        end

        function TPThemDongPushed(app, event)
            app.TPBangDuLieu.Data(end+1,:) = [NaN NaN];
            TPClearResult(app,'Điền đủ x, y của dòng mới trước khi tính.');
        end

        function TPXoaDongPushed(app, event)
            if size(app.TPBangDuLieu.Data,1) > 2
                app.TPBangDuLieu.Data(end,:) = [];
            end
            TPClearResult(app,'Bảng đã cập nhật. Nhấn Tính để tính lại.');
        end

        function TPTinhPushed(app, event)
            TPClearResult(app,'Đang tính...');
            try
                pp = app.TPPhuongPhapDropDown.Value;
                if strcmp(app.TPNguonDropDown.Value,'ham')
                    f = TPDocBieuThuc(app.TPBieuThucEditField.Value);
                    N = app.TPNEditField.Value;
                    if N > 100000
                        error('TichPhan:GioiHanGiaoDien','Giao diện hỗ trợ N không vượt quá 100000.');
                    end
                    [I,x,y] = TPTichPhanHam(f,app.TPCanAEditField.Value, ...
                        app.TPCanBEditField.Value,N,pp);
                    a = app.TPCanAEditField.Value;
                    b = app.TPCanBEditField.Value;
                else
                    data = app.TPBangDuLieu.Data;
                    if ~isnumeric(data) || size(data,2) ~= 2
                        error('TichPhan:BangDuLieu','Bảng phải gồm hai cột số x và y.');
                    end
                    x = data(:,1); y = data(:,2);
                    switch pp
                        case 'hinhthang', I = TPHinhThangXY(x,y);
                        case 'simpson13', I = TPSimpson13XY(x,y);
                        case 'simpson38', I = TPSimpson38XY(x,y);
                    end
                    N = numel(x)-1; a = x(1); b = x(end);
                end
                app.TPKetQuaEditField.Value = sprintf('%.15g',I);
                if isempty(y)
                    app.TPThongTinLabel.Text = 'Hai cận bằng nhau: I = 0, không cần lấy mẫu.';
                else
                    plot(app.TPUIAxes,x,y,'o-','LineWidth',1.2,'MarkerSize',4);
                    grid(app.TPUIAxes,'on');
                    xlabel(app.TPUIAxes,'x'); ylabel(app.TPUIAxes,'y');
                    title(app.TPUIAxes,'Các nút tính tích phân');
                    app.TPThongTinLabel.Text = sprintf('Khoảng [%g, %g] | N = %d | %d điểm',a,b,N,numel(x));
                end
                app.TPTrangThaiLabel.Text = 'Đã tính xong. Kết quả I là tích phân có dấu.';
            catch loi
                TPClearResult(app,['Không tính được: ' loi.message]);
                app.TPTrangThaiLabel.FontColor = [0.72 0.12 0.12];
            end
        end

        function TPDatLaiPushed(app, event)
            app.TPNguonDropDown.Value = 'ham';
            app.TPPhuongPhapDropDown.Value = 'hinhthang';
            app.TPBieuThucEditField.Value = 'x.^3.*sin(x)';
            app.TPCanAEditField.Value = 0;
            app.TPCanBEditField.Value = 1;
            app.TPNEditField.Value = 12;
            x = (0:6).'/6;
            app.TPBangDuLieu.Data = [x x.^3];
            TPUpdateMode(app);
            TPClearResult(app,'Sẵn sàng. Nhập dữ liệu và nhấn Tính tích phân.');
        end

        function TPStartupFcn(app)
            TPUpdateMode(app);
        end
    end

    methods (Access = private)
        function createComponents(app)
            app.UIFigure = uifigure('Visible','off','Name','Tích phân', ...
                'Position',[100 100 894 571]);
            app.TabGroup = uitabgroup(app.UIFigure,'Position',[1 1 894 571]);
            app.TPTab = uitab(app.TabGroup,'Title','Tích phân');
            app.TPNguonLabel = uilabel(app.TPTab,'Text','Nguồn dữ liệu','Position',[20 490 112 24]);
            app.TPNguonDropDown = uidropdown(app.TPTab,'Items',{'Hàm số','Bảng x, y'},'ItemsData',{'ham','bang'},'Value','ham','Position',[140 490 190 26]);
            app.TPPhuongPhapLabel = uilabel(app.TPTab,'Text','Phương pháp','Position',[365 490 120 24]);
            app.TPPhuongPhapDropDown = uidropdown(app.TPTab,'Items',{'Hình thang','Simpson 1/3','Simpson 3/8'},'ItemsData',{'hinhthang','simpson13','simpson38'},'Value','hinhthang','Position',[495 490 350 26]);
            app.TPHamPanel = uipanel(app.TPTab,'Title','Hàm số và khoảng tích phân','Position',[20 240 310 230]);
            app.TPBieuThucLabel = uilabel(app.TPHamPanel,'Text','f(x)','Position',[14 167 280 22]);
            app.TPBieuThucEditField = uieditfield(app.TPHamPanel,'text','Value','x.^3.*sin(x)','Position',[14 138 280 28]);
            app.TPCanALabel = uilabel(app.TPHamPanel,'Text','Cận a','Position',[14 105 80 22]);
            app.TPCanAEditField = uieditfield(app.TPHamPanel,'numeric','Value',0,'Position',[14 78 80 27]);
            app.TPCanBLabel = uilabel(app.TPHamPanel,'Text','Cận b','Position',[112 105 80 22]);
            app.TPCanBEditField = uieditfield(app.TPHamPanel,'numeric','Value',1,'Position',[112 78 80 27]);
            app.TPNLabel = uilabel(app.TPHamPanel,'Text','Số khoảng N','Position',[210 105 86 22]);
            app.TPNEditField = uieditfield(app.TPHamPanel,'numeric','Value',12,'Position',[210 78 84 27]);
            app.TPHuongDanLabel = uilabel(app.TPHamPanel,'Text',{'Biến x; sin, cos, exp, log, sqrt, abs...','Ví dụ: x.^3.*sin(x). N tối đa 100000.'},'Position',[14 17 280 47],'WordWrap','on');
            app.TPBangPanel = uipanel(app.TPTab,'Title','Bảng dữ liệu (x tăng nghiêm ngặt)','Visible','off','Position',[20 240 310 230]);
            app.TPBangDuLieu = uitable(app.TPBangPanel,'Data',[(0:6).'/6,((0:6).'/6).^3],'ColumnName',{'x','y'},'ColumnEditable',[true true],'ColumnWidth',{130 130},'RowName',{},'Position',[12 45 284 161]);
            app.TPThemDongButton = uibutton(app.TPBangPanel,'push','Text','Thêm dòng','Position',[12 10 132 27]);
            app.TPXoaDongButton = uibutton(app.TPBangPanel,'push','Text','Bỏ dòng cuối','Position',[162 10 134 27]);
            app.TPDieuKienLabel = uilabel(app.TPTab,'Text','N là số khoảng; có N+1 điểm.','Position',[20 188 310 40],'WordWrap','on');
            app.TPKetQuaLabel = uilabel(app.TPTab,'Text','Tích phân I','FontWeight','bold','Position',[20 147 95 30]);
            app.TPKetQuaEditField = uieditfield(app.TPTab,'text','Editable','off','Value','','Position',[115 147 215 30]);
            app.TPTinhButton = uibutton(app.TPTab,'push','Text','Tính tích phân','Position',[20 96 145 35]);
            app.TPDatLaiButton = uibutton(app.TPTab,'push','Text','Đặt lại','Position',[185 96 145 35]);
            app.TPUIAxes = uiaxes(app.TPTab,'Position',[365 195 485 270]);
            app.TPThongTinLabel = uilabel(app.TPTab,'Text','Kết quả là tích phân có dấu.','Position',[365 118 480 60],'WordWrap','on');
            app.TPTrangThaiLabel = uilabel(app.TPTab,'Text','Sẵn sàng. Nhập dữ liệu và nhấn Tính tích phân.','Position',[20 22 825 58],'WordWrap','on','FontColor',[0.18 0.18 0.18]);
            title(app.TPUIAxes,'Các nút tính tích phân');
            xlabel(app.TPUIAxes,'x'); ylabel(app.TPUIAxes,'y');
            app.TPNguonDropDown.ValueChangedFcn = createCallbackFcn(app, @TPNguonChanged, true);
            app.TPPhuongPhapDropDown.ValueChangedFcn = createCallbackFcn(app, @TPPhuongPhapChanged, true);
            app.TPBieuThucEditField.ValueChangedFcn = createCallbackFcn(app, @TPInputChanged, true);
            app.TPCanAEditField.ValueChangedFcn = createCallbackFcn(app, @TPInputChanged, true);
            app.TPCanBEditField.ValueChangedFcn = createCallbackFcn(app, @TPInputChanged, true);
            app.TPNEditField.ValueChangedFcn = createCallbackFcn(app, @TPInputChanged, true);
            app.TPBangDuLieu.CellEditCallback = createCallbackFcn(app, @TPInputChanged, true);
            app.TPThemDongButton.ButtonPushedFcn = createCallbackFcn(app, @TPThemDongPushed, true);
            app.TPXoaDongButton.ButtonPushedFcn = createCallbackFcn(app, @TPXoaDongPushed, true);
            app.TPTinhButton.ButtonPushedFcn = createCallbackFcn(app, @TPTinhPushed, true);
            app.TPDatLaiButton.ButtonPushedFcn = createCallbackFcn(app, @TPDatLaiPushed, true);

            app.UIFigure.Visible = 'on';
        end
    end

    methods (Access = public)
        function app = TichPhan
            createComponents(app);
            registerApp(app,app.UIFigure);
            runStartupFcn(app,@TPStartupFcn);
            if nargout == 0, clear app; end
        end

        function delete(app)
            delete(app.UIFigure);
        end
    end
end

function I = TPHinhThangXY(x, y)
% Hinh thang ghep cho bang x,y; chap nhan khoang cach khong deu.
[x, y] = TPKiemTraDuLieu(x, y);
I = sum(diff(x).*(y(1:end-1)/2 + y(2:end)/2));
if ~isfinite(I)
    error('TichPhan:KetQuaKhongHuuHan', 'Ket qua vuot kha nang bieu dien so.');
end
end

function I = TPSimpson13XY(x, y)
% Simpson 1/3 ghep: luoi deu va N chan.
[x, y] = TPKiemTraDuLieu(x, y);
N = numel(x) - 1;
if mod(N, 2) ~= 0
    error('TichPhan:SoKhoangSimpson13', 'Simpson 1/3 yeu cau N chan.');
end
h = TPKiemTraLuoiDeu(x);
% Chi so MATLAB bat dau tu 1; nut i le nam o y(2),y(4),...
I = (h/3)*(y(1) + y(end) + 4*sum(y(2:2:end-1)) ...
    + 2*sum(y(3:2:end-2)));
if ~isfinite(I)
    error('TichPhan:KetQuaKhongHuuHan', 'Ket qua vuot kha nang bieu dien so.');
end
end

function I = TPSimpson38XY(x, y)
% Simpson 3/8 ghep: luoi deu va N chia het cho 3.
[x, y] = TPKiemTraDuLieu(x, y);
N = numel(x) - 1;
if mod(N, 3) ~= 0
    error('TichPhan:SoKhoangSimpson38', 'Simpson 3/8 yeu cau N chia het cho 3.');
end
h = TPKiemTraLuoiDeu(x);
i = (1:N-1).';
w = 3*ones(size(i));
w(mod(i,3) == 0) = 2;
I = (3*h/8)*(y(1) + y(end) + sum(w.*y(2:end-1)));
if ~isfinite(I)
    error('TichPhan:KetQuaKhongHuuHan', 'Ket qua vuot kha nang bieu dien so.');
end
end

function [I, x, y] = TPTichPhanHam(f, a, b, N, phuongPhap)
% Tich phan ham so bang hinhthang, simpson13 hoac simpson38.
if ~(ischar(phuongPhap) || isstring(phuongPhap))
    error('TichPhan:PhuongPhap', 'Ten phuong phap khong hop le.');
end
phuongPhap = lower(string(phuongPhap));
if ~isscalar(phuongPhap) || ~any(phuongPhap == ["hinhthang","simpson13","simpson38"])
    error('TichPhan:PhuongPhap', 'Chon hinhthang, simpson13 hoac simpson38.');
end
N = TPKiemTraN(N);
if phuongPhap == "simpson13" && mod(N,2) ~= 0
    error('TichPhan:SoKhoangSimpson13', 'Simpson 1/3 yeu cau N chan.');
end
if phuongPhap == "simpson38" && mod(N,3) ~= 0
    error('TichPhan:SoKhoangSimpson38', 'Simpson 3/8 yeu cau N chia het cho 3.');
end
[x, y, dau] = TPLayMauHam(f, a, b, N);
if dau == 0
    I = 0;
    return
end
switch phuongPhap
    case "hinhthang"
        I = TPHinhThangXY(x, y);
    case "simpson13"
        I = TPSimpson13XY(x, y);
    case "simpson38"
        I = TPSimpson38XY(x, y);
end
I = dau*I;
end

function f = TPDocBieuThuc(bieuThuc)
% Doc bieu thuc mot bien x voi cac phep toan va ham toan hoc da ho tro.
if ~(ischar(bieuThuc) || (isstring(bieuThuc) && isscalar(bieuThuc)))
    error('TichPhan:BieuThuc','Nhap mot bieu thuc theo bien x.');
end
s = char(bieuThuc);
if isempty(strtrim(s)) || numel(s) > 2048
    error('TichPhan:BieuThuc','Bieu thuc rong hoac qua dai (toi da 2048 ky tu).');
end
mau = '(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?|[A-Za-z][A-Za-z0-9_]*|\.[*/^]|[+*/^()\-]';
t = regexp(s,mau,'match');
if ~strcmp(strjoin(t,''),regexprep(s,'\s+',''))
    error('TichPhan:BieuThuc','Bieu thuc co ky tu khong duoc ho tro.');
end
ham = {'sin','cos','tan','asin','acos','atan','sinh','cosh','tanh', ...
    'exp','log','log10','sqrt','abs'};
canToanHang = true;
ngoac = 0;
for k = 1:numel(t)
    a = t{k};
    if ~isempty(regexp(a,'^(?:\d+\.?\d*|\.\d+)(?:[eE][+-]?\d+)?$','once')) ...
            || any(strcmp(a,{'x','pi'}))
        if ~canToanHang, saiCuPhap(); end
        canToanHang = false;
    elseif any(strcmp(a,ham))
        if ~canToanHang || k == numel(t) || ~strcmp(t{k+1},'(')
            saiCuPhap();
        end
    elseif strcmp(a,'(')
        if ~canToanHang, saiCuPhap(); end
        ngoac = ngoac + 1;
    elseif strcmp(a,')')
        if canToanHang || ngoac == 0, saiCuPhap(); end
        ngoac = ngoac - 1;
    elseif any(strcmp(a,{'+','-'}))
        % Dau don ngoi hoac phep cong/tru.
        canToanHang = true;
    elseif any(strcmp(a,{'*','/','^','.*','./','.^'}))
        if canToanHang, saiCuPhap(); end
        canToanHang = true;
    else
        error('TichPhan:BieuThuc','Chi dung bien x, pi va cac ham toan hoc da ho tro.');
    end
end
if canToanHang || ngoac ~= 0, saiCuPhap(); end
try
    f = str2func(['@(x)' strjoin(t,'')]);
catch
    saiCuPhap();
end
end

function saiCuPhap()
error('TichPhan:BieuThuc','Cu phap chua dung. Vi du: x.^3.*sin(x) hoac exp(-x.^2).');
end

function [x, y] = TPKiemTraDuLieu(x, y)
% Kiem tra bang du lieu va chuyen x, y thanh vector cot double.
if ~isnumeric(x) || ~isnumeric(y) || ~isvector(x) || ~isvector(y) ...
        || ~isreal(x) || ~isreal(y)
    error('TichPhan:DuLieuKhongHopLe', 'x va y phai la vector so thuc.');
end
if numel(x) ~= numel(y)
    error('TichPhan:ChieuDuLieu', 'x va y phai co cung so phan tu.');
end
if numel(x) < 2
    error('TichPhan:ThieuDiem', 'Can it nhat hai diem du lieu.');
end
x = double(x(:));
y = double(y(:));
if any(~isfinite(x)) || any(~isfinite(y))
    error('TichPhan:DuLieuKhongHopLe', 'Du lieu khong duoc chua NaN hoac Inf.');
end
if any(diff(x) <= 0)
    error('TichPhan:ThuTuNut', 'Cac gia tri x phai tang nghiem ngat.');
end
if ~isfinite(x(end) - x(1))
    error('TichPhan:KhoangQuaLon', 'Khoang x vuot kha nang bieu dien so.');
end
end

function h = TPKiemTraLuoiDeu(x)
% x da duoc TPKiemTraDuLieu kiem tra va chuyen thanh vector cot.
h = (x(end) - x(1))/(numel(x) - 1);
% Dung sai gom sai so bieu dien toa do va sai so tuong doi cua buoc.
dungSai = 16*eps(max(abs(x))) + 1e-12*abs(h);
if dungSai >= 0.01*abs(h)
    error('TichPhan:LuoiKemPhanGiai', ...
        'Buoc luoi qua nho so voi do lon toa do; hay doi goc hoac don vi x.');
end
if any(abs(diff(x) - h) > dungSai)
    error('TichPhan:LuoiKhongDeu', 'Simpson ghep yeu cau cac nut x cach deu.');
end
end

function N = TPKiemTraN(N)
% N la tong so khoang con, khong phai so diem.
if ~isnumeric(N) || ~isscalar(N) || ~isreal(N) || ~isfinite(N) ...
        || N < 1 || N ~= fix(N) || N >= flintmax
    error('TichPhan:SoKhoangKhongHopLe', 'N phai la so nguyen duong hop le.');
end
N = double(N);
end

function [x, y, dau] = TPLayMauHam(f, a, b, N)
% Lay N+1 mau tren luoi tang; dau luu chieu cua tich phan.
if ~isa(f, 'function_handle') || ~isscalar(f)
    error('TichPhan:HamKhongHopLe', 'f phai la mot function handle.');
end
if ~isnumeric(a) || ~isnumeric(b) || ~isscalar(a) || ~isscalar(b) ...
        || ~isreal(a) || ~isreal(b) || ~isfinite(a) || ~isfinite(b)
    error('TichPhan:CanKhongHopLe', 'Hai can phai la cac so thuc huu han.');
end
N = TPKiemTraN(N);
a = double(a);
b = double(b);
dau = sign(b - a);
if a == b
    x = a;
    y = [];
    return
end
if ~isfinite(b - a)
    error('TichPhan:KhoangQuaLon', 'Khoang tich phan qua lon.');
end
x = linspace(min(a,b), max(a,b), N+1).';
try
    % Goi tung nut de ho tro ca ham hang va ham viet theo bien vo huong.
    y = arrayfun(f, x);
catch loi
    error('TichPhan:KhongTinhDuocHam', 'Khong tinh duoc f(x): %s', loi.message);
end
if ~isnumeric(y) || ~isreal(y) || any(~isfinite(y))
    error('TichPhan:GiaTriHam', 'f(x) phai tra ve so thuc huu han tai moi nut.');
end
[x, y] = TPKiemTraDuLieu(x, y);
end
