Message-ID: <476576FB.70108@joow.be>
Date: Sun, 16 Dec 2007 20:05:31 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: ohci_schedule_iso_tasklets weirdness
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

In ohci1394.c, shouldn't the following:

-----------------------------------------------------------
static void ohci_schedule_iso_tasklets(struct ti_ohci *ohci,
                       quadlet_t rx_event,
                       quadlet_t tx_event)
{
    struct ohci1394_iso_tasklet *t;
    unsigned long mask;
    unsigned long flags;

    spin_lock_irqsave(&ohci->iso_tasklet_list_lock, flags);

    list_for_each_entry(t, &ohci->iso_tasklet_list, link) {
        mask = 1 << t->context;

        if (t->type == OHCI_ISO_TRANSMIT && tx_event & mask)
            tasklet_schedule(&t->tasklet);
        else if (rx_event & mask)
            tasklet_schedule(&t->tasklet);
    }

    spin_unlock_irqrestore(&ohci->iso_tasklet_list_lock, flags);
}
-----------------------------------------------------------

be:

-----------------------------------------------------------
static void ohci_schedule_iso_tasklets(struct ti_ohci *ohci,
                       quadlet_t rx_event,
                       quadlet_t tx_event)
{
    struct ohci1394_iso_tasklet *t;
    unsigned long mask;
    unsigned long flags;

    spin_lock_irqsave(&ohci->iso_tasklet_list_lock, flags);

    list_for_each_entry(t, &ohci->iso_tasklet_list, link) {
        mask = 1 << t->context;

        if (t->type == OHCI_ISO_TRANSMIT && tx_event & mask)
            tasklet_schedule(&t->tasklet);
        else if (t->type == OHCI_ISO_RECEIVE && rx_event & mask)
            tasklet_schedule(&t->tasklet);
    }

    spin_unlock_irqrestore(&ohci->iso_tasklet_list_lock, flags);
}
-----------------------------------------------------------


The reason I'm asking is because of this:

I use the following to track what happens:
-----------------------------------------------------------
static void ohci_schedule_iso_tasklets(struct ti_ohci *ohci,
                       quadlet_t rx_event,
                       quadlet_t tx_event)
{
    struct ohci1394_iso_tasklet *t;
    unsigned long mask;
    unsigned long flags;

    spin_lock_irqsave(&ohci->iso_tasklet_list_lock, flags);

    list_for_each_entry(t, &ohci->iso_tasklet_list, link) {
        mask = 1 << t->context;

        if (t->type == OHCI_ISO_TRANSMIT && tx_event & mask) {
            DBGMSG("sched TX task (%p) for context %d", t, t->context);
            tasklet_schedule(&t->tasklet);
        }
        else if (rx_event & mask) {
            DBGMSG("sched RX task (%p) for context %d", t, t->context);
            tasklet_schedule(&t->tasklet);
        }
    }

    spin_unlock_irqrestore(&ohci->iso_tasklet_list_lock, flags);
}
-----------------------------------------------------------

Resulting in:
[107587.684046] raw1394:poll
[107587.684049] raw1394:poll
[107585.300073] ohci1394: fw-host1: IntEvent: 000000c0
[107585.300076] ohci1394: fw-host1: sched RX task (f6e7e644) for context 0
[107585.300080] ohci1394: fw-host1: sched RX task (c2ff9654) for context 0
[107585.300084] ohci1394: fw-host1: sched TX task (c2ff9654) for context 0
[107585.300092] iso:rcv cy 1751
...
[107587.691159] raw1394:poll
[107585.307435] ohci1394: fw-host1: IntEvent: 00000040
[107585.307440] ohci1394: fw-host1: sched TX task (c2ff9654) for context 0
[107587.691521] raw1394:poll
[107587.691524] raw1394:poll
[107585.307571] ohci1394: fw-host1: IntEvent: 00000080
[107585.307580] ohci1394: fw-host1: sched RX task (f6e7e644) for context 0
[107585.307583] ohci1394: fw-host1: sched RX task (c2ff9654) for context 0
[107585.307607] iso:rcv cy 1811

The TX task gets scheduled as if it were an RX task, which I don't think 
is intended.

The behavior of course is logical since if there is no TX event, the 
'tx_event & mask' fails and the else test is evaluated.


using the 'fixed' version:
-----------------------------------------------------------
static void ohci_schedule_iso_tasklets(struct ti_ohci *ohci,
                       quadlet_t rx_event,
                       quadlet_t tx_event)
{
    struct ohci1394_iso_tasklet *t;
    unsigned long mask;
    unsigned long flags;

    spin_lock_irqsave(&ohci->iso_tasklet_list_lock, flags);

    list_for_each_entry(t, &ohci->iso_tasklet_list, link) {
        mask = 1 << t->context;

        if (t->type == OHCI_ISO_TRANSMIT && tx_event & mask) {
            DBGMSG("sched TX task (%p) for context %d", t, t->context);
            tasklet_schedule(&t->tasklet);
        }
        else if (t->type == OHCI_ISO_RECEIVE && rx_event & mask) {
            DBGMSG("sched RX task (%p) for context %d", t, t->context);
            tasklet_schedule(&t->tasklet);
        }
    }

    spin_unlock_irqrestore(&ohci->iso_tasklet_list_lock, flags);
}
-----------------------------------------------------------

I get:

[107057.312676] iso:que cy 939
[107057.312680] iso:que cy 940
[107057.312698] raw1394:poll
[107057.312700] raw1394:poll
[107054.929245] ohci1394: fw-host1: IntEvent: 00000040
[107054.929249] ohci1394: fw-host1: sched TX task (f6903ad4) for context 0
[107057.313330] raw1394:poll
[107057.313333] raw1394:poll
[107054.929381] ohci1394: fw-host1: IntEvent: 00000080
[107054.929387] ohci1394: fw-host1: sched RX task (f6903a44) for context 0
[107054.929398] iso:rcv cy 889
[107054.929399] iso:rcv cy 890
[107054.929400] iso:rcv cy 891
[107054.929402] iso:rcv cy 892

Greets,

Pieter



