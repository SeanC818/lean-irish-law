import React from "react";
import { H, In, Page, Table, useSizes } from "../components";
import { brief, euro } from "../data";

const { usc } = brief;

export const Hook: React.FC = () => {
  const s = useSizes();
  return (
    <Page>
      <In at={0}>
        <H size={s.h1}>A €1 pay rise that costs {euro(usc.loss)}</H>
      </In>
      <div style={{ marginTop: s.v ? 96 : 80 }}>
        <Table
          head={["Gross", "USC", "Take-home"]}
          rows={[
            { at: 24, cells: [euro(usc.grossBefore), euro(0), euro(usc.netBefore)] },
            { at: 48, strong: true, cells: [euro(usc.grossAfter), euro(usc.grossAfter - usc.netAfter), euro(usc.netAfter)] },
          ]}
        />
      </div>
    </Page>
  );
};
