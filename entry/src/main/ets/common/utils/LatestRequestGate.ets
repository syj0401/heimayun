export class LatestRequestGate {
  private currentToken: number = 0;

  issueToken(): number {
    this.currentToken += 1;
    return this.currentToken;
  }

  invalidate(): void {
    this.currentToken += 1;
  }

  isLatest(token: number): boolean {
    return token === this.currentToken;
  }
}
