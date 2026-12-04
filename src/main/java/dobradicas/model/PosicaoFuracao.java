package dobradicas.model;

/** Lado da peça (eixo Y) onde a furação de dobradiça vai sair. */
public enum PosicaoFuracao {
    /** Junto da borda de baixo do desenho (Y = Width - recuo). Era o único comportamento antes. */
    BAIXO("Embaixo"),
    /** Junto da borda de cima do desenho (Y = recuo). */
    CIMA("Em cima");

    private final String descricao;

    PosicaoFuracao(String descricao) {
        this.descricao = descricao;
    }

    @Override
    public String toString() {
        return descricao;
    }
}
