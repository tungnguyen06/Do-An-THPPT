%[text] Tên: Nguyễn Quang Tùng
%[text] MSSV: 24207047
%[text] # Báo cáo Lab 3
%[text] ## Bài 1:
%[text] Sử dụng hàm syms để tạo phương trình $fx=x^2-2sin(x)+1/2$ dưới dạng symbol trong  Matlab. Dùng lệnh fxi = matlabFunction(fx) để chuyển phương trình sang dạng  hàm. Tính fxi(2).
syms x;
fex = x^2 - 2*sin(x) + 1/2;
fexi = matlabFunction(fex);
fexi(2);
disp("Gia tri tai fxi(2) = " + num2str(fexi(2))); %[output:37f3c87c]
xValues = 0:0.1:4;
plot(xValues, fexi(xValues), 'LineWidth', 1.5); %[output:89802c54]
grid on; %[output:89802c54]
xlabel('x'); ylabel('f(x)'); %[output:89802c54]
text(2, fexi(2), 'fxi(2)'); %[output:89802c54]
%[text] ## Bài 2:
%[text] Viết hàm (function) trong Matlab để thực hiện các phương pháp chia đôi, lặp, tiếp tuyến  (Newton) và dây cung với định dạng tín hiệu vào và ra như sau:
%[text] Phương pháp chia đôi: function \[c,n\] =chiadoi(fx, a, b, saiso)  
%[text] Phương pháp lặp: function \[x1,n\]=lap(fx, fp, a, b, saiso)  
%[text] Phương pháp tiếp tuyến: function \[x1,n\]=tieptuyen(fx, a, b, saiso)   
%[text] Phương pháp dây cung: function \[x1,n\]=daycung(fx, a, b, saiso)  
%[text] Trong đó: 
%[text] • fx là hàm cần tìm gần đúngđúng.
%[text] • fp là hàm lặp.
%[text] • a, b là khoảng phân li nghiệm.
%[text] • saiso là sai số cho phép.
%[text] • n là số lần lặp của phép tính.
%[text] a. Tìm nghiệm gần đúng của phương trình x − sinx = 0.25 với khoảng phân li nghiệm \[ -1, 2\] và sai số không lớn hơn 0.005. Cho biết phương pháp nào có số lần lặp nhiều nhất và giải thích:
fx = @(x) x - sin(x) - 0.25;
fp = @(x) sin(x) + 0.25;
a = -1; 
b = 2;
saiso = 0.005;

[c_cd, n_cd] = chiadoi(fx, a, b, saiso);
[x_lap, n_lap] = lap(fx, fp, a, b, saiso);
[x_tt, n_tt] = tieptuyen(fx, a, b, saiso);
[x_dc, n_dc] = daycung(fx, a, b, saiso);

fprintf('Câu a:\n') %[output:3310a9c0]
fprintf('Chia doi: x = %.6f, so lan lap = %d\n', c_cd, n_cd); %[output:5320d71b]
fprintf('Lap: x = %.6f, so lan lap = %d\n', x_lap, n_lap); %[output:10ddb15e]
fprintf('Tiep tuyen: x = %.6f, so lan lap = %d\n', x_tt, n_tt); %[output:1b0b8784]
fprintf('Day cung: x = %.6f, so lan lap = %d\n', x_dc, n_dc); %[output:6fed0a9f]
%[text] ### Giải thích:   
%[text] Phương pháp chia đôi có số lần lặp nhiều nhất
%[text] Giải thích: Phương pháp chia đôi chỉ thu hẹp khoảng nghiệm một cách tuyến tính bằng cách lấy trung điểm ở mỗi bước  mà không khai thác thông tin độ dốc hay dạng đồ thị của hàm $f(x)$. Do đó, tốc độ hội tụ chậm hơn và tốn nhiều bước lặp nhất để đạt cùng một mức sai số.  
%[text] ## 
%[text] b. Lặp lại câu a với khoảng phân li nghiệm \[1, 2\]. Cho biết phương pháp nào có số lần  lặp ít nhất và giải thích.
fx = @(x) x - sin(x) - 0.25;
fp = @(x) sin(x) + 0.25;
a = 1; 
b = 2;
saiso = 0.005;

[c_cd, n_cd] = chiadoi(fx, a, b, saiso);
[x_lap, n_lap] = lap(fx, fp, a, b, saiso);
[x_tt, n_tt] = tieptuyen(fx, a, b, saiso);
[x_dc, n_dc] = daycung(fx, a, b, saiso);

fprintf('\nCâu b:\n') %[output:956ba041]
fprintf('Chia doi: x = %.6f, so lan lap = %d\n', c_cd, n_cd); %[output:90ebf26b]
fprintf('Lap: x = %.6f, so lan lap = %d\n', x_lap, n_lap); %[output:3ac91844]
fprintf('Tiep tuyen: x = %.6f, so lan lap = %d\n', x_tt, n_tt); %[output:2f4d730c]
fprintf('Day cung: x = %.6f, so lan lap = %d\n', x_dc, n_dc); %[output:55cb84ca]
%[text] ### Giải thích:
%[text] Phương pháp chia đôi có số lần lặp nhiều nhất
%[text] Giải thích: Phương pháp chia đôi chỉ thu hẹp khoảng nghiệm một cách tuyến tính bằng cách lấy trung điểm ở mỗi bước  mà không khai thác thông tin độ dốc hay dạng đồ thị của hàm $f(x)$. Do đó, tốc độ hội tụ chậm hơn và tốn nhiều bước lặp nhất để đạt cùng một mức sai số.  
%[text] 
%[text] c. Dùng phương pháp chia đôi, dây cung, và tiếp tuyến để tính gần đúng nghiệm của  phương trình $x^2-sin(\\pi x)$ = 0 với sai số nhỏ hơn $5.10^{-5}$ và khoảng phân li nghiệm lần lượt  là \[-0.5, 0.5\] và \[-0.05, 0.5\]. Giải thích sự khác biệt giữa 2 trường hợp:
fx = @(x) x.^2 - sin(pi*x);
saiso = 5e-5;
a1 = -0.5; 
b1 = 0.5;
a2 = -0.05;
b2 = 0.5;

[c_cd1, n_cd1] = chiadoi(fx, a1, b1, saiso);
[x_tt1, n_tt1] = tieptuyen(fx, a1, b1, saiso);
[x_dc1, n_dc1] = daycung(fx, a1, b1, saiso);

fprintf('\nCâu c:\n') %[output:8b127dbb]
fprintf('Trường hợp 1:\n') %[output:61695efb]
fprintf('Chia doi: x = %.6f, so lan lap = %d\n', c_cd1, n_cd1); %[output:85e9e9e1]
fprintf('Tiep tuyen: x = %.6f, so lan lap = %d\n', x_tt1, n_tt1); %[output:1113d400]
fprintf('Day cung: x = %.6f, so lan lap = %d\n', x_dc1, n_dc1); %[output:92b7f125]

[c_cd2, n_cd2] = chiadoi(fx, a2, b2, saiso);
[x_tt2, n_tt2]  = tieptuyen(fx, a2, b2, saiso);
[x_dc2, n_dc2]  = daycung(fx, a2, b2, saiso);

fprintf('Trường hợp 2:\n') %[output:923f76ad]
fprintf('Chia doi: x = %.6f, so lan lap = %d\n', c_cd2, n_cd2); %[output:83d4c850]
fprintf('Tiep tuyen: x = %.6f, so lan lap = %d\n', x_tt2, n_tt2); %[output:1cc5d98c]
fprintf('Day cung: x = %.6f, so lan lap = %d\n', x_dc2, n_dc2); %[output:8d3342c3]
%[text] ### Giải thích:
%[text] Trường hợp 1 (Khoảng $\[-0.5, 0.5\]$):
%[text] Chia đôi: x = 0.000000, số lần lặp = 1 (Do điểm giữa $c = \\frac{-0.5 + 0.5}{2} = 0$, và $f(0) = 0$ nên tìm được nghiệm ngay bước đầu tiên).
%[text] Ở Trường hợp 2, khoảng $\[-0.05, 0.5\]$ bị lệch hẳn về phía dương nhiều hơn, khiến phương pháp chia đôi phải mất tới 14 bước lặp để thu hẹp khoảng cách với độ chính xác yêu cầu do bước nhảy bị giới hạn chặt chẽ hơn ở biên.

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright"}
%---
%[output:37f3c87c]
%   data: {"dataType":"text","outputData":{"text":"Gia tri tai fxi(2) = 2.6814\n","truncated":false}}
%---
%[output:89802c54]
%   data: {"dataType":"image","outputData":{"dataUri":"data:image\/png;base64,iVBORw0KGgoAAAANSUhEUgAAAf0AAAEyCAYAAADwcgnpAAAQAElEQVR4AeydDXBV53nnn2RowYyQSSZ8CZNIWNmEuEBogsHFgWmNq3Qc2ywNWYuQmJIZGRvvgAPhhh171xPTJeYjC11sE4ZlxxmKsiUjO6besQOdrlyzISYtBqZjdiMjjxEyIh6PDCrjTdhJ9T\/wXl9d7pWupPvxvuf8GB6dj3s+nuf3nHv+5\/047\/3o7\/gHAQhAAAIQgEAiCHzU+AcBCEAAAhCAQCII5Bb9RIROkBCAAAQgAIFkEUD0k5VvooUABCAAgQQTGIzoJxgToUMAAhCAAATCJ4Doh59DIoAABCAAAQgURGD4ol\/QadgIAhCAAAQgAIFKE0D0K50Bzg8BCEAAAhAoE4FSiX6Z3Oc0EIAABCAAAQgUSgDRL5QU20EAAhCAAAQCJ1Be0Q8cFu5DAAIQgAAEQiaA6IecPXyHAAQgAAEIDIKAD6I\/CHfZFAIQgAAEIACBoRJA9IdKjv0gAAEIQAACgRHwV\/QDA4m7EIAABCAAAd8JIPq+Zwj\/IAABCEAAAkUiEJroFylsDgMBCEAAAhBIHgFEP3k5J2IIQAACEEgogaBFf9euXTZ16lSb2mszZ860U6dO9Ulj5ucLFiywCxcu9PmcBQhAAAIQgECSCAQr+hL05uZmO3r0qJ05c8a2bdtmDz\/8cFrYDx8+bJmfNzY22po1a6ynpydJ+SVWCEAAAhCAQJpAkKIv4X7llVdMQj5+\/PgomLlz59rkyZPt5MmTkbDv3bu3z+eLFy+2S5cuWXt7e7Q9fyAAAQhAAAJJIxCk6FdVVdn+\/ftt5cqV6XxdvnzZzp07Fy27+fr6+mhZf0aPHm1jxoyxI0eOaBGDAAQgAAEIJI5AkKKfK0stLS1RSV8lfn1eXV1tEyZM0GxkelCoqakxi5au\/9PR0WEYDLgGuAa4BrgG8l0D1ytHeGtiIfpq33\/mmWdsw4YNJnEfbBqU4O985zs2f\/58DAZcA1wDXANcAzmvATUpSy8GqzE+bR+86DvB37dvn02fPj3N9uLFi9bV1ZVeVj+Azs7O9HLmTEdHh\/3iF7+wLVu2RM0GajoIzVavXh2FRAz7K55DclH5HOj7G4c8xCWOOORCMUgnohttwH+CFv1169ZFPfQPHTrUR\/DVfq9OfW1tbenUqJ1fHfnmzZuXXpc9M2fOHFPzQIgm3xWPpiH6L5\/le+gxxCWOOOQiDjFwPc315p7srifdo0K2YEVfJfxjx47ZgQMHzPXgd4lQFf+KFSuiBwL3br7a\/NWRr66uzm028DSgLSZOnGjf\/OY3TdOA3O7jqnwPPQYFFIc4iEGZ9MPIhR95iIsXQYq+hFzv4J89ezZ6CnQD9GiqhwElZ+HChdEre3pS1nptv3379iG1+et4vptuDPfff7\/vbvbrXxxiUIBxiIMYlEk\/jFz4kYe4eBGk6Ktk39raGg3Ko4F5Mi3zNT7Nu8+0vfYrQuI4BAQgAAEIQCBIAkGKfpCkcRoCEIAABCBQYQKIfrESwHEgAAEIQAACnhNA9D1PEO5BAAIQgAAEikUA0S8WydzHYS0EIAABCEDAGwKIvjepwBEIQAACEIBAaQkg+qXlm\/vorIUABCAAAQhUgACiXwHonBICEIAABCBQCQKIfiWo5z4nayEAAQhAAAIlJYDolxQvB4cABCAAAQj4QwDR9ycXuT1hLQQgAAEIQKBIBBD9IoHkMBCAAAQgAAHfCSD6vmcot3+shQAEIAABCAyaAKI\/aGTsAAEIQAACEAiTAKIfZt5ye81aCEAAAhCAQD8EEP1+4PARBCAAAQhAIE4EEP04ZTN3LKyFAAQgAAEIRAQQ\/QgDfyAAAQhAAALxJ4Doxz\/HuSNkLQQgAAEIFEzgyic+a5f\/cEXB2\/u6IaLva2bwCwIQgAAEvCDw9nsf2D1PH7fffHKe\/fU\/\/9YLn4bqBKI\/VHLx3I+oIAABCEAgg4ATfK366OV37eu3\/J5mgzVEP9jU4TgEIAABCJSSgBN8TSX41T9LlfJ0ZTk2ol8WzIGfBPchAAEIJIyAhH5V8xum6Sc\/PsqeuXdcLAgg+rFII0FAAAIQgECxCEjom4+9Y0fe7DYJ\/s77ptmUj40q1uErehxEv6L4gz45zkMAAhCIJQEJ\/pMvv5UW\/Nvrx8YmTkQ\/NqkkEAhAAAIQGC6BJ19uNwm+jtM4e6LFSfAVE6IvCljxCHAkCEAAAoESaD52Pi34qYZaSzXUBRpJfrcR\/fxs+AQCEIAABBJC4NW2blPHPYWbiqngKzZEXxSwUhPg+BCAAAS8JaCOexp8Rw6qSj8VwxK+YpMh+qKAQQACEIBAIglkCr566j\/VOC3WHBD9WKfX8+BwDwIQgEAFCTjB11SC\/\/qjt1XQm\/KcGtEvD2fOAgEIQAACHhGQ0KsNX1MJ\/gsPzfLIu9K5guiXji1HHhoB9oIABCBQUgISer2a5wbfkeBL+Et6Uk8Ojuh7kgjcgAAEIACB8hDQ4Dt6PU9Cr9H2NC3PmSt\/FkS\/8jnAg0IIsA0EIACBIhBQCV+D70jo1VM\/boPvDIQI0R+IEJ9DAAIQgEAsCKh0L8FXMBL8OL+apxhzGaKfiwrrQiGAnxCAAAQKIiDBV8c9bZyK8eA7iq8\/Q\/T7o8NnEIAABCAQPAF13HOCn9QSvksiou9IMI0PASKBAAQgcI2ABN+Ntjfv5rEW98F3roWdd4Lo50XDBxCAAAQgEDIBJ\/iaquPewVXJeBe\/v5wh+v3R4bM4ESAWCEAgQQQk9KrS11SCr3fxExR+3lAR\/bxo+AACEIAABEIkIKGX4Cdx8J2B8oXoD0SIz+NNgOggAIFYEZDga\/AdJ\/hJG3xnoGQi+gMR4nMIQAACEAiGgARf7+KrSl+Cn7TBdwZKFKI\/ECE+TyIBYoYABAIk4Ebbk+t6NQ\/BF4m+huj35cESBCAAAQgESECD76iEL9eTPPiO4u\/PEP3+6PAZBDIJMA8BCHhJQIKvjntyDsEXhfyG6OdnwycQgAAEIOA5AXXcc4KvKv1UQ53nHlfWPUS\/svw5e\/gEiAACEKgQAQk+o+0NDj6iPzhebA0BCEAAAh4QcIKvqXrqM9peYUmJhegfPnzYli5daj09PemoNa91U6dONWcLFiywCxcupLdhBgIlI8CBIQCBkhGQ0KuEr6kEn9H2CkcdvOhL8Juamq6LuL293caMGWMnT560M2fORNba2mrjx4+\/bltWQAACEIBAGAQk9GrD19QJvqZheF95L4MVfZXYVXJfu3at3XnnndeR7OrqikS\/qqrqus9YAYEKEeC0EIDAMAhI6DX4DqPtDR1isKKvkB955BE7ceKEzZp1\/S8ntbW12enTpwdVtd\/R0WHOrly5YhgMuAa4BrgG\/LkGJPh6F7+meoRt\/+qnbW5tVUnv004PNJXmxMGCFX1V0y9atChvDiT61dXV6er9xsZGW7JkSb9t+uoDMH\/+fJNt3LjRzp49G4zpojx\/\/nww\/uZiG4cYFNeg4\/DwOiMGf7775OJqLh79ySlzgv+Vz1bZp0ZeKvn9bs+ePZEeSBOkD3kFJ6APghX9gRhv3brV9u\/fb656f9myZTZ58mRraWnJu+uWLVuifbTf8uXLbdKkScHYhAkTbNy4ccH4m4ttHGJQXHGIgxj8+e6Ti0n2o5Mf2O7XuqN79zduu8keXzStLPc66YD0QLZ69ero\/KH\/ia3oZydG4l9TU5O9us\/ynDlzbO7cuZHV1tbaqFGjgrEbbrjBRo4cGYy\/udjGIQbFVaQ4KppLYvDnu5\/0XDx3qtt2tJ6P7tWphlpLNdSV7bshHXCaIH2InAj8TyxF33XyU89+lx+9wtfZ2Wn19fVuFVMIQAACEPCYwKtt3aae+nIxdU3wNY8NnUAsRV\/t\/bNnz7a9e\/em393ft29fRElPbdEMfyAQIgF8hkBCCLz93gemd\/EVbuPsiVEJX\/PY8AjEUvSFRG36qs6fMWNG1IO\/ubnZtm\/fnm7j1zYYBCAAAQj4RyBT8PUO\/lON0\/xzMlCPYiH6K1eujDrgqd0+Mw8SfgbmySTCfEwJEBYEYkPACb6mEvzXH70tNrH5EEgsRN8HkPgAAQhAAALDIyChV5W+phJ8htcdHs9ceyP6uaiwDgJxIEAMEAiIgIRenfY0dYKvaUAhBOEqoh9EmnASAhCAQHwJSOgl+AyvW\/ocI\/qlZ8wZIOATAXyBgFcEJPgaXjdT8G+vH+uVj3FyBtGPUzaJBQIQgEBgBCT4Gl5XVfmphjpD8EubQES\/tHw5OgTCIICXEKgAgSdfbo\/G09ep9S6+TPNY6Qgg+qVjy5EhAAEIQCAPgUzBTzHaXh5KxV+N6BefKUeEQFwIEAcESkKg+dj5dAkfwS8J4rwHRfTzouEDCEAAAhAoNgEJvnrq67gIviiU1xD98vLmbBAInwARQGCIBNRT3wm+2u9TDXVDPBK7DZUAoj9UcuwHAQhAAAIFE+i8eMW++P1j0fbzbh5rjKcfoSj7H0S\/7Mg5IQRiSYCgIJCXgAT\/gefOR5\/r1byDq2ZF8\/wpPwFEv\/zMOSMEIACBxBBQlf7i3adMwi\/B5wd0Kpt6RL+y\/Dk7BOJNgOgSTUCC735Ap6Z6hLU0TU80Dx+CR\/R9yAI+QAACEIgZAQm+Ou1pKsH\/4b+daCrpxyzM4MJB9INLGQ5DIHgCBBBzAhJ6Cb4bT18lfAl\/zMMOIjxEP4g04SQEIACBMAhI8DXanhP8nfdNo4TvUeoQfY+SgSsQSDQBgg+egARfP6CjAXhUlS\/B5wd0\/Eorou9XPvAGAhCAQLAEJPjuF\/M0+A6C718qEX3\/coJHEIDAhwSYC4SAqvQzBZ\/R9vxMHKLvZ17wCgIQgEAwBJzgy2GV8BF8kfDTEH0\/84JXEIBAfwT4zBsCmYKfaqi1FOPpe5ObXI4g+rmosA4CEIAABAYkoA57qtLXhikEXxi8N0Tf+xThIAQgUCABNisjAQm+3sXXKRF8UQjDEP0w8oSXEIAABLwh8GpbtznBpw3fm7QU5AiiXxAmNoIABIIlgONFJaB38TWevg4qwX+qcZpmsUAIIPqBJAo3IQABCFSagAT\/8xt\/Hrkx7+axhuBHKIL6g+gHlS6chQAEikSAwwySQKbga7S9g6tmDfIIbO4DAUTfhyzgAwQgAAGPCUjwXZW+BP\/1R2\/z2Ftc648Aot8fHT6DAASSRYBoryPgBF9TBP86PMGtQPSDSxkOQwACECgPAQm9SviaSvBfeIgq\/fKQL91ZEP3SseXIEIBAPAgkMgoJfbbgS\/gTCSNGQSP6MUomoUAAAhAoBgEJvt7D11RCrxK+psU4NseoLAFEv7L8OTsEIBAqgZj6LaGX4B95s9sk9Ah+vBKN6Mcrn0QDAQhAYMgEEPwhowtmR0Q\/mFThKAQgEACBYF3MFvyd902LSvrBBoTjOQkg+jmxsBICEIBAcgjkEvzb68cmB0CCIkX0E5RsQoUABCpEwOPTSvCbj71jrg1fJXwE3+OEDdM1RH+YANkdAhCAUVSAnAAAEABJREFUQKgEnOA\/+fJbUVU+gh9qJgv3G9EvnBVbQgACECgmgYoeK1vwUw11Rgm\/oikpy8kR\/bJg5iQQgAAE\/CGQLfj6iVyZPx7iSakIIPqlIstxIQABCAyFQBn2URu+q9KX2KuUX4bTcgoPCCD6HiQBFyAAAQiUi8CTL7cbgl8u2v6dB9H3Lyd4BAEIQCCbQFGWneDrYJTwRSF5hugnL+dEDAEIJJBApuCnGmot1VCXQAqEXBHR37Vrl02dOjWn6TPSAgEIQAACBRAocBMEv0BQCdisbKJ\/4cIFW7BgQST04nrmzBnLZfpMDwQzZ860U6dOaRGDAAQgAIEhEkDwhwgupruVRfQl+GvWrLEDBw5EQr9y5cq8OPWZHgYOHTpkmzZtyrsdH0AAAhCAQE4C6ZUIfhoFM9cIlEX0x48fb\/v37zdNr513wIm21T4DbsgGEIAABCBwHQEE\/zokrOglUBbR7z1P+n9PT4+p5J9eUYSZw4cP29KlS03Hzjyc+geoqUCmpoVinzfzXMxDAAIQ8IVATsH3xTn8qCiBsov+5cuXbcmSJSZBzhX5tm3bBvVQIMFvamq67lBa39zcbEePHo2aFBobG01NDNkPBtftyAoIQAACARNA8ANOXhlcL7voq9r+scces82bN\/cpnavTnjrvvfDCCwWFrVK7Su9r1661O++8s88+Eva9e\/eahF7n04eLFy+2S5cuWXt7uxYxCEAAArEjMATBjx0DAuqfQNlFX+4sXLgwKoGfO3fO5s2bZ\/Pnz7d77703Eu\/W1taC2\/4feeQRO3HihM2aNUuHTZtqE3Ts+vr69LrRo0fbmDFj7MiRI+l12TMdHR3m7MqVK4bBgGuAayCUayBT8NfecZOtvWMK97Bh3sedHmiarRehLldE9AVLJfCdO3dqNhLa9evX29atW6PlQv5o\/0WLFuXdtLq62iZMmJD+vKqqympqatLLuWbUL0APILKNGzfa2bNngzFdlOfPnw\/G31xs4xCD4opDHMTgz3e\/kFw8+pNT0dC6uq813TrWln5uxPDuBUW+9xUSg747vtmePXuiQqk0QfogvqFbxUR\/3bp16dL97t27r6vurwTYLVu2RG8Z6K2B5cuX26RJk4IxPeCMGzcuGH9zsY1DDIorDnEQgz\/f\/YFy8aOTH9ju17qjW2aqodYeXzTNu\/vAQDHoe+OjSQekB7LVq1dHjEP\/U3bRd23xeg\/\/pz\/9aVS6z6zuv+uuuwbVkS9fAi5evGhdXV3pj9XO39nZmV7ONTNnzhybO3duZLW1tTZq1Khg7IYbbrCRI0cG428utnGIQXHFIQ5i8Oe7318udrS+Yztaz0e3Mwl+qqGulPeAIR+7vxj0nfHVpANOE6QPEejA\/5Rd9MXrnnvuidrip0+frsXIVF2v9nx9Fq0Yxh+130+ePNna2trSR1E7vzryqQ9BeiUzEIAABAIlkNmGn+ot4ad6BT\/QUHC7jATKLvoSd\/W4zxejPtM2+T4vZL3a71esWGF6ZU81C9qnpaUl6shXV8ePTIgHBgEIhEvAK8EPF2MiPS+L6Et41QlC00Ipa1vtU+j22dupyUCv7KlqRoPz6AFg+\/btpgeC7G1ZhgAEIBACgbff+8Cc4H\/y46MsRQk\/hLR55WNZRF8ldwmuBuWRAGvgnHwUNGiPttG79xs2bMi3WZ\/1Gq9fHS2yBV3rNY6\/TE0H8qPPjixAAAIQCISABL\/52Du9ov+WSfAbZ0\/sFX1vay4DoZo8N8si+sIqwZXwSoBfeuml6Nf2JO7Zpm21jd6\/z2zz13oMAhCAQBIJdF68Ygh+EjNf\/JjLJvqZrut9fAl7LlPpPHNb5iEAAQgkmYAE\/+AbPbbt7zrCL+EnOZGexF4W0Vf7vIbMVbV+5rwnDHADAhCAgJcEVKV\/4Pivo\/fwqdL3MkXBOVUW0Q+OCg5DAAIQqDABCb6r0q+pHmExbsOvMOlknb4soq\/2fPWk16\/hqTe9hlrUfHZ7vpZVI6DagGSlgWghAAEIfEhAgr+q+Y2o054E\/yufrYrG0v9wC+YgMDQCZRF9uaa2erXh66dup0yZYhp6V8vZps5+ekjQPhgEIACBpBFwgn\/kze6oDX\/7V+vtgTljk4bBjIhLQqBsou+8l6BL2PUevVvHFAIQgAAEzCT49zx93Jzg77xvmt1e\/zHQQKBoBMou+kXznANBAAIQiBEBJ\/iaqtPeCw\/N6hV8SvhZKWZxmAQQ\/WECZHcIQAACwyUgoVcJX1Mn+JoO97jsD4FsAoh+NhGWIQABCJSRgIQewR8mcHYvmACiXzAqNoQABCBQXAIIfnF5crSBCSD6AzNiCwhAAAJFJyDB\/\/zGn0ed91SVrzZ8TYt+ouQekMhzEED0c0BhFQQgAIFSEnCCr3NI6BF8kcDKQQDRLwdlzgEBCEDgGoHmY+dNJXwtSvBff\/S26H18LWNlIJDwUyD6Cb8ACB8CECgfgSdfbjeNtKczalhdCb7mMQiUiwCiXy7SnAcCEEg0AQn+ky+\/FTFINdTaU43Tonn+eEEgMU4g+olJNYFCAAKVIpAt+KmGukq5wnkTTgDRT\/gFQPgQgEDpCKjDHoJfOr4lP3IMT4DoxzCphAQBCFSegAS\/+dg70S\/lqcNeqrdKP0UJv\/KJSbgHiH7CLwDChwAEik9Agq8Oe2rDl+Cr0x6CX3zOFTpi0KdF9INOH85DAAK+EZDga1hd90t5EnuZb37iTzIJIPrJzDtRQwACJSDgBF9TlfD107gq5ZfgVBzSNwKB+IPoB5Io3IQABPwmIKFXCV9TCb5G2bu9fqzfTuNd4ggg+olLOQFDAALFJvBqW3c0yl6m4Ev4i30ejhccAe8cRvS9SwkOQQACIRHQK3kq4ctnCb1G2dNUyxgEfCOA6PuWEfyBAASCISDBVw99Oay2ewm+5jEI9Euggh8i+hWEz6khAIEwCagaP1PwUw0MqxtmJpPnNaKfvJwTMQQgMAwCEnw36I4OI8FPMeiOUGDDI1CWvRH9smDmJBCAQBwISPAzB91J9ZbwUwh+HFKbmBgQ\/cSkmkAhAIHhEJDgq8Meg+4MhyL7DppAkXdA9IsMlMNBAALxI+AEX1P1zNc7+Oq4F79IiSjuBBD9uGeY+CAAgWERaD52nnfwh0WQnUtAYMiHRPSHjI4dIQCBuBNQD3214SvOeTePNb2Sp5K+ljEIhEgA0Q8xa\/gMAQiUlICq8SX47h38VEOtHVw1q6Tn5OAQGDaBAg6A6BcAiU0gAIHkEMgUfJXqJfgpeugn5wKIeaSIfswTTHgQgEDhBCT46qGvdnwJvjrrIfiF82NLLwn0cQrR74ODBQhAIKkEnOBrKsFXD30EP6lXQ3zjRvTjm1sigwAECiSgkv3nN\/7cMgVfwl\/g7mwGgWAIpEU\/GI9xFAIQgEARCajDHj30iwiUQ3lNANH3Oj04BwEIlIqASvUSfHrol4owx\/WRwACi76PL+AQBCEBgeAQk+OqwJ8FXNX6qodZS9NAfHlT2DoIAoh9EmnASAhAoFgEn+JpeFfw6BL9YcDmO9wSGJPreR4WDEIAABHIQUHV+doc9vZaXY1NWQSCWBBD9WKaVoCAAgUwCKtVL8FWdr\/USeobUFQksaQSKKPpJQ0e8EIBACASyBT\/V237\/VOO0EFzHRwgUnQCiX3SkHBACEPCFQOfFK7Z49ynTe\/hX2+\/psOdLbvCjMgRKLvqVCYuzQgACSSfw3Kluu\/vZjj4D7qTooZ\/0yyLx8SP6ib8EAACBeBFw1fluwB2V8DWkrqbxipRoIDB4AhUS\/cE7yh4QgAAEBiLgBN912Gu6daz98ruzDcEfiByfJ4VAbEW\/p6fHli5dalOnTk3bggUL7MKFC0nJLXFCIFEEJPgacMe1369eMNEemDM2UQwIFgIDEfBK9AdydjCft7e325gxY+zkyZN25syZyFpbW238+PGDOQzbQgACARDQ63jZ79\/Tfh9A4nCx7ARiK\/pdXV2R6FdVVZUdKieEAATKQ0Clewm+q86fd\/NY4\/378rDnLGESCED0hwa2ra3NTp8+Paiq\/Y6ODnN25coVw2DANeDvNSDBV3W+BL+meoStveMme+6B6XxvuXcV7RpweqDp0JTIv71iLfrV1dXp6v3GxkZbsmRJv2366gMwf\/58k23cuNHOnj0bjOmiPH\/+fDD+5mIbhxgUVxzi8D2G54\/+ylx1vgRfHfaWfm5En+vf9xh0rRRicYgj1Bj27NkT6YE0Qfrgn4QP3qNgRX+gULdu3Wr79+83V72\/bNkymzx5srW0tOTddcuWLdE+2m\/58uU2adKkYGzChAk2bty4YPzNxTYOMSiuOMThawy\/Hfkx+9HJD6yp5Xz0PVavfL2O1\/Qnn77u2vc1Bl0jg7E4xBFqDNIB6YFs9erV0TUX+p\/Yin52YiT+NTU12av7LM+ZM8fmzp0bWW1trY0aNSoYu+GGG2zkyJHB+JuLbRxiUFxxiMPHGC5cNvva3jdsR+tVwU811Ebt91PHV+W87n2MQdfHYC0OcYQag3TAaYL0oY9gBLoQM9G\/mgW9lqfX8w4fPnx1Re9fvcLX2dlp9fX1vUv8hwAEQiLwalt3ujpfpXsJforR9UJKIb56QiCWoq\/X8mbPnm179+41ib1Y79u3T5OoFB\/N8AcCEPCewNvvfWDqna8Oe3JWgq\/qfARfNDAIDJ5ALEVfGNSmr+r8GTNmmAboaW5utu3bt6fb+LUNBgEI+EtAgi+xV+98eZm6Vp0v4dcyBgEIDJ5AbEVfKCT8DMwjEhgEwiKg0r3rnS+Rl+CnqM4PK4l46yWBWIt+\/8T5FAIQ8I2ASvcSfFe6l+BTne9blvAnZAKIfsjZw3cIxIiABN9V50vsU1Tnxyi7hOILAUQ\/KxMsQgAC5SUgsVfpvm91fp2lqM4vbyI4WyIIIPqJSDNBQsBPAhL8Vc1vmKvO19j5qs5vnD3RT4fxCgKBE0D0C0ogG0EAAsUm4Er3R97sNledf3DVrGi+2OfieBCAwFUCiP5VDvyFAATKREClewm+K91L8FW6pzq\/TAngNIkmgOgPI\/3sCgEIDI6ARtajs97gmLE1BIpJANEvJk2OBQEI5CTgSvcSfM1Tus+JiZUQKDkBRL\/oiDkgBCCQSUAiL7F31fkpXsXLxMM8BMpKANEvK25OBoHkEJDYq+2+76t4tbyKl5xLgEg9JIDolykpnAYCSSKQ2XavuF3pPsW798KBQaBiBBD9iqHnxBCIHwFXuld1vuZpu49fjokobAKIfkXzx8khEB8CzcfOm8Q+u+3+9vqx8QmSSCAQOAFEP\/AE4j4EKk1AJXq13WtkPc1Tuq90Rjg\/BPITQPTzs6nYJ5wYAqEQkNi70r3EPnWtZz6l+1AyiJ9JI4DoJy3jxAuBIhBQif7up45HY+ZrXoK\/875p9MwvAlsOAYFSEkD0S0m3qMfmYBCoDIHDhw\/b1KlTI\/v+D3b2Cn276TW8zDHzX3\/0Nvs31fhyX4sAABAASURBVL+xBQsWmLZ3nl64cMHuvvtuO3XqVLRK05kzZ0bH0jF37doVrdcfzcs0j0EAAqUhgOiXhitHhUBsCLz00ku2fv16+8v\/8b\/tx5e\/0Cv6b0Wx6ZfwMsfMHz9+vLW2ttrChQujz\/Vn8+bNtnr1aps+fXok\/MuWLbNt27bZmTNn7OjRo9bc3Jx+SNBnx48fj7bTvhgEIFB8Aoh+8ZmW9YicDAKlJPCNb3zDWlpaTOKd+ot77Pw\/\/LXd+OLDtuKzv7GnGqfZx3\/\/ii1dutTWrVtnKtVnlvRP9ZbuL126ZHPnzo1cPHLkiN1yyy3pZT0kNDY2mh4qtEFVVZUtWbLENm3aZD09PVqFQQACRSaA6BcZKIeDQFwIdF68Yn+w7Hv2\/6b8kV3+3J\/bx+\/bYY98e639+d1\/ZvZ\/D0Vh7tu3L5o+\/vjj0TTzz7PPPmuzZs0yibnWr1y50vbv359e1rq2tjZN0jZjxgzTg0J7e3t6HTMQgEDxCCD6xWPp0ZFwBQLDI3Dg+K\/tgefO27a\/64gONPaGEeaq8u+\/\/347dOhQVE0vEd+wYUMfIdcOKql3dnZafX29FnOaagJee+010\/HcBqNHj7YxY8aYagXcOqYQgEDxCHy0eIfiSBCAQOgE1BP\/7qeO2+oDbaaSvnrl\/0FNla2541OmecWn9vkHH3zQnnrqqahqX8tan2mXL1+OSuwTJkzIXJ2el+CrDV9NA5n7q1agpqbGsmsA0jsyAwEIDIsAoj8sfGHtjLcQyEdAYv\/kyx\/2yq+pHmFNt461X353tk2fXJVvt7zi3NXVZe+\/\/37O\/Zzg68FBVf7ZG\/VXO5C9LcsQgMDgCCD6g+PF1hCIFYFMsXfD5zbOnmgtTdPtgTljc8Yq0Va1\/hNPPBFV82e+oud2UAn\/xhtvdIvpqba99957o6aBXIKvDSnliwIGgdIQQPRLwzWgo+JqUglkj5Wv6nu126tXvuZzcVFbvXrXq1r+61\/\/uqm0LvFXz\/3M7V3bvEr8br0eFtauXWu7d+\/u81qf+1xTHX+gvgDaDoMABIZGANEfGjf2gkCwBFS6V7t95lj5hQ6fq176586ds8WLF0fxq11+8uTJ0St90Yprf3K1zT\/77LNRO39TU1N6cB4N0KMHCIm9dnV9AebNm6dFDAIQKDIBRL\/IQONyOOKIHwGJvYQ+12h6qYa6vAFv3brVXFW85ltbW03v2GsHibuq+rVe6\/SZG5xHvfJffPHF6P19battNChPtml\/HUfbnDx50j7zmc9Eg\/loGYMABIpLANEvLk+OBgHvCGSKvar0VXWfaqhNv4JXKofVK18CLiEv5Bwq7R84cKDPK3yF7Mc2EIBA4QQQ\/cJZsaWBICQCEnvXI19iL9\/VSU\/t9qnekr3EX+tKaRq+d8eOHQUNrauBfjSYjx4WSukTx4ZAkgkg+knOPrHHkkCm2Gf2yJfY99dJrxQwVOV\/8ODBgqrr1YQgK4UfHBMCELhKANG\/yoG\/wyDArn4QyCX2Ks07sb+9PvcreH54jxcQgEA5CCD65aDMOSBQQgL9ib1+8haxLyF8Dg2BwAgg+oElLBx38bTUBCT2rje+q8Z3JXvEvtT0OT4EwiSA6IeZN7xOMAGJvd6z16t3roMeYp\/gC4LQITAIAoj+IGCx6fAJcIShE5DAO7E\/8mZ39AM4rjc+Jfuhc2VPCCSJAKKfpGwTa3AEVKqX2KtUr6r8bLFXb3za7INLKw5DoGIEEP2KoefEHxJgLpuAxN69Yy+x17Kq8FPXBtWR2Gs5ez+WIQABCPRHANHvjw6fQaDMBF5t6zaJvEr2mZ3zJPaqwk+VaVCdMofN6SAAgTIRQPTLBJrTDJ5AUvZQKd6V6u95+ripOl+xqySvEr0Te63DIAABCAyHAKI\/HHrsC4FhEMgUe5XqtSyhz+ycp\/lhnIJdIQABCPQhgOj3wcGC\/wTC9lDCrlK964UvsVdEEvtUb3u9SvUq3dM5T1QwCECg2AQQ\/WIT5XgQyCIgoVeVfWZbfXYvfIl9qre9PmtXFiEAAQgUlQCiX1ScHKxSBHw8r8RepXp1ypPgS\/jlJ6V6UcAgAIFKEED0K0Gdc8aWgIR+R+s71tRy3r74\/WOWXX2vH7+hVB\/b9BMYBLwngOh7nyIcHDqB8uwpoVeJPrOd\/h\/PfXDdiHmqvqetvjw54SwQgEBuAoh+bi6shUC\/BJzQq+pephK9a6ef86kqe3zhJ+yX351tdMrrFyMfQgACZSaA6F8D\/ptPzjPdtK8tMokxgaGEJpFXm7za5j\/+7b83J\/RarzZ6vVongVfV\/XMPTLe7p1UN5TTsAwEIQKCkBBD9a3gl+g\/+9Nf24Q29vbc9tt00Qtq1TZgkjIAEPbPaXoIv4ReGbKGX4Ev49RkGAQhAwFcCsRb9Xbt22dSpUyNbsGCBXbhwIW8eRrz7f6I2WG1w9Wb\/Vq\/ov2UaIU2lOrXXSgB4CBChOJqZ8i5Rl7h\/+PD3VroGyAm964yH0MfzOiAqCMSZQGxF\/\/Dhw9bc3GxHjx61M2fOWGNjo61Zs8Z6enpy5nPU6Z\/a3y6fYqqe1U091VBr824eG20rMVDVv9pt9RDgBEHiwINAhCjIP8qrE3k91OnhTjnVOgUkkdc1IHHXNaFrQ\/N0xhMdDAIQCJFALEVfwr53795I6MePHx\/lZfHixXbp0iVrb2+PlvP90Y1eN\/VUQ50dXDXL3vvBH0cPAqmMhwDt+\/Z7H0RjpPMgIBr+m\/Ilk6BL2DMf3LROD3WKQvlXNb0TeV0DWtY1oc8xCEAAAiETiKXoX7582c6dO2f19fXp3IwePdrGjBljR44cSa8rdEZCkMp6CJAopAp8EFApUjUCslfbugs9LdsNkYDEXSYxl8CLv0rxMi1rvQ6tvMok6irBuwc8zSPyIoRBAAJxIxBL0VeSqqurbcKECZqNrKqqympqaqL5fH86OjrM2ZUrVyyf1VSPsLm1Vbb2jimmntoXNn8pej2rpWl677qbTK9suXNIfFSKVI2ALFfzgERIDwP5zsf6\/LkQX7ETQwl6LoEXf+VDeVNu1t5xkylXeqVOtmPJp23JrE\/kzff1\/PP7w7aw4RqIzzXg9EBT3UPiYLEV\/aEkZ+nSpTZ\/\/vzINm7caGfPni3YPvIvv7ZPjbxkSz83wp6+5xP2j\/++1g7ef5PtXjzRmm4dG9kXJo9KuyWxklDpQUBipYeB8ev\/IXoVTCXSb\/334\/boT07Z0z97w54\/+iv7xT+39+vL66+\/bs8884wdP3683+0GE1O5t80Xg2KXiYVMbP5sxzFzvMRODMUzU+Al8np1Tu\/MKw\/Kh3KjHClXpYovXxylOl8pjksMhX\/3S8E\/85jkonK52LNnT6QH0gXpQ\/oGHvBMbEX\/4sWL1tXVlU6N2vk7OzvTy7lmtmzZYvv3749s+fLlNmnSpGHZFz4zxb7yxTp7fNG0yNQ+3Pmfb4tqBVzzQHYTQefFKyY7+EaP7X6t2x4\/\/G40pOvdz3bYF\/7rW6apbOP\/6rYfnfwgsr8\/a9bWM8pafvaqjRs3blg+Dzfmwe7\/25EfM9mb\/zLKFMff\/NOvbc\/pUab4NJRtZsxiIRMbjXjncuiq6BtnT4wGwxFbleBlP\/zGdGv6k09HeRisb4Pd3m2vkt7zzz8fXC6c\/5oSw\/C++2JYLCMXlcuFdMBpwurVq90tJ+hpLEVf7feTJ0+2tra2dHLUzq+OfPPmzUuvy57RPjfddJPJRowYYe+++25J7Pd\/0221o3rs67f8XmTP3DvOTn7709HbA3+7fIpt+NKYaL0+13aZfuqBQPbcqW7b0Xo+snXPv2Xf\/tklu\/inT9qtT5+1mv\/wc5u79XhkS\/7bGyZb+1x777bvRKZ9nf2y4wPLtAuXzWSZsWu5EMs8jju+phqLXiYf5ItM\/mX6+bW9p+2\/HPutXf7DFaZ9ZJnC\/tHL75pYfGnS\/zeZGGVy07LsS5OuRNtl+l\/u+VGjrtbolPu8xTwfMZTmuz+UHJGLyuVCOiA9kM2ZMyfzVhzsfCxFX+33K1asiF7Zc+\/mt7S0RB356urqrkuWS6iqb1SNUylbtuhPTfbM2q\/Zi3\/5zci6f7zaxj7\/rciqf5ayqlc32+h\/2mujTr8Q2e+\/fcQ0xoBEMTMwNR\/IVN0tU9W3mhJkqgp3pqrxTFPTgmzGD35lzrRciGUexx1fU51TJh\/ki0y+OX\/lu0xxyBSTYpQpXsWv2MXi1DNNJhOjDX9xT7rqrVI5y3VeXUeKTdP58+d76WMuvzPXyXdi8CN35MKfPEj4pRf6boRqsRR9JWPhwoXRK3tz586NBufRO\/vbt283PRDo80xTErdkVO276hzfpj\/e81f2N3\/1n+wn319lLf\/x30X2\/LqF9sJDn49qCf7n126IpqotkL3w0KyoultNCM5UBa53zzNN1ePObIj\/3P5u6o6v8zmTD+oZL5Nv8jHT5xce+nwUi2JSjDLF61se8OdqExgc4JC0a0A6McRbpDe7xVb0RXjlypXRwDwanKe1tdXcO\/v6LNsk\/HpACN3+aEa9OdNrZxLcVEOdOZPgqm9BpmnQGWfv\/eCPbSjm9ndTd3ydz5l8kD8y+SY\/Q+c9VP\/Zb67BAAahXQPSiWztCG051qIfWjLwFwIQgAAEIFBKAoh+KelybAgMigAbQwACECgtAUS\/tHw5OgQgAAEIQMAbAoi+N6nAEQjkJsBaCEAAAsUigOgXiyTHgQAEIAABCHhOANH3PEG4B4HcBFgLAQhAYPAEEP3BM2MPCEAAAhCAQJAEEi36Go9fo11NnTo1GsBn3bp1Xidx165dkZ\/yd8GCBeZGG8zl9KlTp2zmzJnp7bWP7\/EpDpeTw4cPa9F7U04G4lrOXBQDmK4rXV+6ZmQDxVeMcw7nGPJPfsrkt\/zPd7yQcuG+C4pLpmstX1y+rJeP8lWme6tiyOdbSLnIjEH3poGus8ztfZtPtOg\/\/vjjVlNTEw3gc\/LkSdMP8uii9S1J8kcXmkYVPHr0aORvY2OjrVmzxvJ9qY4cOWIPPvhgtK0GJ5Jt3bpVh\/LWFEtTU5MpRm+dzHBM18rmzZsz1uSeDSkXEswlS5ZEo1nqmvH9eyHB1\/dWfsrfuHwv3HfB3Z\/0ndD3X\/eB3FdZ5dfq+yAf5atyId91j83nWUjfCxeDvh9PPPGEWwxy+tEgvS6C03rKfO211+z++++PjqbheTVe\/yuvvJJXSKMNK\/BHN4C9e\/dGN2I3quDixYtNPyDU3t6e0yP92FB9fX3Oz3xcqRvGjBkzItemTJkSTX39o2tHtSi6wWlEsYH8rHwuBvLww88lnlrS9aWpz98L3YCPHTtm+t7KT\/krv+PwvdD3uqOjI31\/0vd+9uzZ9tJLLylM70z3KN079dAlX+Xgl7\/8ZVN+lCctZ1tI3wvnux7ylQe3HOI0saLf1dVlH\/nIR2zChAnpvGleXzR94dIrPZjRLwSeO3fOMkVcvyQ4ZswY09Nytov6AurmMIFHAAAGFUlEQVTG973vfS9dva8SUfZ2Pi1PnDgxKuHr9xF88iufLz\/84Q9NQzurNJNvG60PLRf6zQrF5W7cikE3Z019M\/koX+Wz803f6\/fff98t9pmGlIvp06ebRFRTBSHhlIBKSLXsm+mhS+Pwr1y5Mu2aHlAkkMpTeuW1mZBycc1lc7UsvubA+TnQNLGiLzD6KV2Jp+ZlEv0bb7xRs95ZdXV1nwcUfcnyCY4eEk6fPm1qU1M1m0pvqgL1WfgXLVrU728j+JQQ3YgLKeHLZ59zIf8GMomNajQyS9MD7VPJz5999lm79dZbTTnK9iPEXEgc9T3W9SYBzXzAyY7Pl2XV2qlNXw8p69evz+lWaLlQHg4cOJCueckZVCArEy36geRo0G7qybq1tdXcU7ceEDZs2GBqzlDV9KAPyA5DJhByLiT4at8PRWz0UNuf0ISYC313VYLWw7tq+vQAIAEa8gVZhh1135G\/O3futK9+9auW654TWi727dtns2bNyvkwWQakRT1FokVfVeZ64nRE+6sadNtUanrx4kWTf+78+uKr9O6WB5r6XIsxkO9x+9zvXFylnSn4vncAlcdO8FUak6BoXSEWQi5cHPPmzTMfmx+df9nTuro606\/S5WqCzN5Wy77mQg8tx48ft2XLlsnN4C2xoq8L7He\/+10fIZWo6iLVxepTZtUEoaaIzLZVPayo3V43gmxf1faU\/UqJYtN2iltTrDwEQsyFbnJ33nln1HHUd8HXw69Kv3oAfvHFF\/ttIgopF7l8Lc8VO7Sz6CFR9xz5XcgRtJ22135ue1\/vUXpoOXTokKmjsZot9IbR2bNnTd8RfVec\/6FMEyv6avNT25\/aAJUs3TzUQ37+\/PmmKjWt88Xkj9pU1bbqviQtLS2mjny5HlB0ccp3baOpYtu0aZPddddd\/d4UtS1WXAKh5ULX18MPPxy97qlqWkfD16l7JWz37t0Dfm9DyoXa8PWgn\/0d1j1L9y7f8qHaFfXc1z1U9xv5pypx1abqjQotZ1pIudD3QM0VznSt6Q0jPQj4mItMzrnmEyv6gqEbhkoIenrTRaiOcUqwPvPN1IFHXyrdDOSvHgDU010PBPqSqbSjDjTyW19AVXNqG23re2zyOS4Wei4kMirF6NUkXTvOsktlPuRLpSzdePVeuK5x56umKkmGnAt9r\/X9zv4O+1zzonun7qEuF\/Jd9yHdj0LOhQ\/XejF9SLTo64vlOsnoKc7nL5SSri+V\/JSpo56+TFrv4tDnWpbpM22jbWW+xyafZc5vPeRo2XcTV5nzM\/Rc6BrS9ZJtupaUGxfn1Wll\/6qUdeLEiT4DUDm\/df2EngvxFncXU+Z1Vlny+c8uH52\/8l0xaOvQc6EYnOnayozNrQ9lmmjRDyVJ+AkBCEAAAhAoBgFEvxgUOQYEIJAmwAwEIOAvAUTf39zgGQQgAAEIQKCoBBD9ouLkYBCAQG4CrIUABHwggOj7kAV8gAAEIAABCJSBAKJfBsicAgIQyE2AtRCAQHkJIPrl5c3ZIAABCEAAAhUjgOhXDD0nhgAEchNgLQQgUCoCiH6pyHJcCEAAAhCAgGcEEH3PEoI7EKgkAQ1tO3PmTNOv1jk\/NKStG9rWravElHNCAALDJ4DoD58hR4BAbAhoaNtt27aZxuCX2OsHeJ544glbv369afjR2ARKIBBIKAFEP6GJJ2wI5CMgcdcvo+3YscO+9a1vmX7tzd\/fEs8XBeshAIFcBBD9XFRYB4GEE1DJ\/uLFi\/b222\/bhg0bBvzZ2oTjInwIBEMA0Q8mVTgKgfIR6Orqsu7ubrt06ZJpvnxnLs6ZOAoEIJCbAKKfmwtrIZBYAj09PbZp0ya75ZZbbNWqVaY2fbXtJxYIgUMgRgQQ\/Rglk1AgUAwC+\/bts3Pnztn27dvtgQceiNr0N2\/eXIxDV\/gYnB4CEED0uQYgAIE0AfXYl8A\/9thjNn78+KgtX236hw4dsl27dqW3YwYCEAiTAKIfZt7wGgIlIaCe+2fOnOnzep5e4ztx4oStXLmyJOes9EE5PwSSRADRT1K2iRUCEIAABBJNANFPdPoJHgIQyE2AtRCIJ4F\/BQAA\/\/\/lNS8CAAAABklEQVQDAKFp8QOQHWTnAAAAAElFTkSuQmCC","height":291,"width":483}}
%---
%[output:3310a9c0]
%   data: {"dataType":"text","outputData":{"text":"Câu a:\n","truncated":false}}
%---
%[output:5320d71b]
%   data: {"dataType":"text","outputData":{"text":"Chia doi: x = 1.170898, so lan lap = 10\n","truncated":false}}
%---
%[output:10ddb15e]
%   data: {"dataType":"text","outputData":{"text":"Lap: x = 1.169773, so lan lap = 8\n","truncated":false}}
%---
%[output:1b0b8784]
%   data: {"dataType":"text","outputData":{"text":"Tiep tuyen: x = 1.171230, so lan lap = 4\n","truncated":false}}
%---
%[output:6fed0a9f]
%   data: {"dataType":"text","outputData":{"text":"Day cung: x = 1.169192, so lan lap = 9\n","truncated":false}}
%---
%[output:956ba041]
%   data: {"dataType":"text","outputData":{"text":"\nCâu b:\n","truncated":false}}
%---
%[output:90ebf26b]
%   data: {"dataType":"text","outputData":{"text":"Chia doi: x = 1.167969, so lan lap = 8\n","truncated":false}}
%---
%[output:3ac91844]
%   data: {"dataType":"text","outputData":{"text":"Lap: x = 1.172741, so lan lap = 5\n","truncated":false}}
%---
%[output:2f4d730c]
%   data: {"dataType":"text","outputData":{"text":"Tiep tuyen: x = 1.171230, so lan lap = 4\n","truncated":false}}
%---
%[output:55cb84ca]
%   data: {"dataType":"text","outputData":{"text":"Day cung: x = 1.169308, so lan lap = 5\n","truncated":false}}
%---
%[output:8b127dbb]
%   data: {"dataType":"text","outputData":{"text":"\nCâu c:\n","truncated":false}}
%---
%[output:61695efb]
%   data: {"dataType":"text","outputData":{"text":"Trường hợp 1:\n","truncated":false}}
%---
%[output:85e9e9e1]
%   data: {"dataType":"text","outputData":{"text":"Chia doi: x = 0.000000, so lan lap = 1\n","truncated":false}}
%---
%[output:1113d400]
%   data: {"dataType":"text","outputData":{"text":"Tiep tuyen: x = 0.787237, so lan lap = 4\n","truncated":false}}
%---
%[output:92b7f125]
%   data: {"dataType":"text","outputData":{"text":"Day cung: x = 0.000000, so lan lap = 5\n","truncated":false}}
%---
%[output:923f76ad]
%   data: {"dataType":"text","outputData":{"text":"Trường hợp 2:\n","truncated":false}}
%---
%[output:83d4c850]
%   data: {"dataType":"text","outputData":{"text":"Chia doi: x = -0.000015, so lan lap = 14\n","truncated":false}}
%---
%[output:1cc5d98c]
%   data: {"dataType":"text","outputData":{"text":"Tiep tuyen: x = -0.000000, so lan lap = 3\n","truncated":false}}
%---
%[output:8d3342c3]
%   data: {"dataType":"text","outputData":{"text":"Day cung: x = 0.000000, so lan lap = 4\n","truncated":false}}
%---
