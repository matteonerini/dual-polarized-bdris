clear; clc;

N = 64;
Xs = [0.01, 0.1, 0.2, 0.5];

Sing = [N         * ones(size(Xs)); Xs.*N.^2];
For2 = [3*N/2     * ones(size(Xs)); (1+Xs).^2./4.*N.^2];
Tree = [2*N-1     * ones(size(Xs)); (1+Xs).^2./4.*N.^2];
Full = [N*(N+1)/2 * ones(size(Xs)); (1+Xs).^2./4.*N.^2];

n = 0:N/2;
Fron = zeros(2,N/2+1,length(Xs));
for iX = 1:length(Xs)
    X = Xs(iX);
    Fron(:,:,iX) = [N+n; (n.*(1+X)+(N-2*n)*sqrt(X)).^2];
end

%% Log scale
figure('defaultaxesfontsize',12);
scatter(Sing(1,:),Sing(2,:),[],[0.0000 0.4470 0.7410],'filled','DisplayName','Single-connected RIS');
hold on;
scatter(For2(1,:),For2(2,:),[],[0.9290 0.6940 0.1250],'filled','DisplayName','Group-connected RIS, group size 2');
scatter(Tree(1,:),Tree(2,:),[],[0.8500 0.3250 0.0980],'filled','DisplayName','Tree-connected RIS');
scatter(Full(1,:),Full(2,:),[],[0.4660 0.6740 0.1880],'filled','DisplayName','Fully-connected RIS');

aa1 = area([Fron(1,:,1),Full(1,1)],[Fron(2,:,1),Full(2,1)],'FaceAlpha',0.1,'linewidth',1.2,'DisplayName','Feasible region');
uistack(aa1, 'bottom');
aa2 = area([Fron(1,:,2),Full(1,2)],[Fron(2,:,2),Full(2,2)],'FaceAlpha',0.1,'linewidth',1.2,'DisplayName','Feasible region');
uistack(aa2, 'bottom');
aa3 = area([Fron(1,:,3),Full(1,3)],[Fron(2,:,3),Full(2,3)],'FaceAlpha',0.1,'linewidth',1.2,'DisplayName','Feasible region');
uistack(aa3, 'bottom');
aa4 = area([Fron(1,:,4),Full(1,4)],[Fron(2,:,4),Full(2,4)],'FaceAlpha',0.1,'linewidth',1.2,'DisplayName','Feasible region');
uistack(aa4, 'bottom');

box on;
set(gca, 'XScale', 'log');
grid on;
set(gca,'GridLineStyle',':','GridAlpha',0.4,'LineWidth',1.2);
xlabel('Circuit complexity');
ylabel('Received power');
legend('location','southeast','FontSize',12);
plots=get(gca, 'Children');
legend(plots([1,2,3,4]));

text(Full(1,4)-300,Full(2,4)-100,'$\chi=0.5$','FontSize',12,'HorizontalAlignment','right','Interpreter','latex')
text(Full(1,3)-300,Full(2,3)-100,'$\chi=0.2$','FontSize',12,'HorizontalAlignment','right','Interpreter','latex')
text(Full(1,2)-300,Full(2,2)-100,'$\chi=0.1$','FontSize',12,'HorizontalAlignment','right','Interpreter','latex')
text(Full(1,1)-300,Full(2,1)-100,'$\chi=0.01$','FontSize',12,'HorizontalAlignment','right','Interpreter','latex')

ax = gca;
ax.XTick = [100,200,500,1000,2000];
ax.YLim = [0 2400];
set(gcf, 'Color', [1,1,1]);
set(gca, 'LineWidth',1.2);