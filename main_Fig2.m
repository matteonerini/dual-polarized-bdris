clear; clc;

Xs = 0:0.01:1;

G_same_Ray_teo = 16/pi^2 * ones(size(Xs));
G_same_LoS_teo = 1 * ones(size(Xs));
G_oppo_Ray_teo = 4*(1+Xs).^2./(pi^2*Xs);
G_oppo_LoS_teo = (1+Xs).^2./(4*Xs);

%% Plot
figure('defaultaxesfontsize',12);
LineW = 1.8; MarkS = 8;
plot(Xs,G_same_Ray_teo,'--s','MarkerIndices',1:20:length(Xs),'linewidth',LineW,'MarkerSize',MarkS,'DisplayName','Same pol.')
hold on;
plot(Xs,G_same_LoS_teo,'--d','MarkerIndices',1:20:length(Xs),'linewidth',LineW,'MarkerSize',MarkS,'DisplayName','Same pol.')
set(gca,'ColorOrderIndex',1)
plot(Xs,G_oppo_Ray_teo,'-h','MarkerIndices',1:20:length(Xs),'linewidth',LineW,'MarkerSize',MarkS,'DisplayName','Opposite pol., Rayleigh')
plot(Xs,G_oppo_LoS_teo,'-p','MarkerIndices',1:20:length(Xs),'linewidth',LineW,'MarkerSize',MarkS,'DisplayName','Opposite pol., LoS')
grid on;
set(gca,'GridLineStyle',':','GridAlpha',0.8,'LineWidth',1.5);
xlabel('$$\chi$$','Interpreter','latex');
ylabel('Gain of BD-RIS over D-RIS')
legend('location','northeast','NumColumns',2,'FontSize',12);
ax = gca;
ax.XTick = 0:0.2:1;
ax.XLim = [0 1];
ax.YLim = [1 4];
set(gcf, 'Color', [1,1,1]);
set(gca, 'LineWidth',1.5);