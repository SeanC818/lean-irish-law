// Every figure on screen comes from here.
// `generated` is written from ../results/summary.json and IeLaw/Constitution/Registry.lean
// by scripts/sync-data.mjs. `brief` holds the headline facts from the project brief,
// each of which is proved in IeLaw/Tax/IncomeTax2026.lean.
import generated from "./data.generated.json";

export const summary = generated.summary;
export const articles = generated.articles;

export const brief = {
  usc: {
    // theorem usc_13000_cliff_edge: netAnnualCents 1_300_000 = 1_300_000, netAnnualCents 1_300_100 = 1_292_116
    grossBefore: 1_300_000,
    grossAfter: 1_300_100,
    netBefore: 1_300_000,
    netAfter: 1_292_116,
    loss: 7_884,
    // theorem usc_dead_zone_every_cent_1300001_to_1308143: first cent of recovery
    breakEven: 1_308_144,
  },
  prsi: {
    before: 35_200,
    after: 35_201,
    weeklyLoss: 330,
    annualLoss: 17_160,
    // theorem prsi_dept_worked_example_377
    deptExampleWeekly: 37_700,
    deptExampleCharge: 857,
    ratePct: "4.35%",
  },
};

// USC charged at €13,001 is the gap between gross and net in the Lean model
// (income tax and PRSI are both €0 at this income).
export const uscAtCliff = brief.usc.grossAfter - brief.usc.netAfter;

const eur = new Intl.NumberFormat("en-IE", { minimumFractionDigits: 2, maximumFractionDigits: 2 });
const whole = new Intl.NumberFormat("en-IE", { maximumFractionDigits: 0 });

export const euro = (cents: number) => `€${eur.format(cents / 100)}`;
export const amount = (cents: number) => eur.format(cents / 100);
export const int = (n: number) => whole.format(n);
