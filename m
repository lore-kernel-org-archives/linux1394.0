Subject: sbp2 intermittently disconnection
Mime-Version: 1.0
From: Jonathan Buzzard <jonathan@buzzard.org.uk>
Message-Id: <E19Zzcc-0002u1-00@jelly.buzzard.org.uk>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  8 14:04:24 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net



I have a problem with a number of firewire sbp2 products, a Maxtor DV3000
60GB drive, a Lacie d2 7200rpm/250GB drive and a Ratox UltraSCSI-Firewire
converter. The problem is that at what appear to be random intervals the
devices disconnects from the SCSI bus. This happens both under Linux and
Windows 2000

Initially I thought the problem was with the Maxtor drive only, and was
hardware related. However Maxtor refused to accept it on warranty return
and pointed me at the following page from their knowledge base (yes I know
the URL is massive)

http://maxtor.custhelp.com/cgi-bin/maxtor.cfg/php/enduser/std_adp.php?p_sid=J34
ZXINg&p_lva=&p_faqid=1076&p_created=1025200185&p_sp=cF9zcmNoPTEmcF9ncmlkc29ydD0
mcF9yb3dfY250PTY0JnBfc2VhcmNoX3RleHQ9JnBfc2VhcmNoX3R5cGU9MyZwX3Byb2RfbHZsMT0zJn
BfcHJvZF9sdmwyPTUmcF9jYXRfbHZsMT1_YW55fiZwX2NhdF9sdmwyPX5hbnl_JnBfcGFnZT0x&p_li
=


The devices are connected through a cardbus adaptor. The page suggest
the problem is related to the IRQ being suspended. For possible remedies 
are listed

    # Reserve the IRQ for the 1394 card.
    # Download the latest service pack for Windows 2000. 
    # Disable ACPI in the BIOS.
    # Disable PCI bus power management for drives connected to portables

Now of these only the second is actually achievable under Win2k on my
laptop and I will not go into what happened when I tried but it was
not nice.

Anyway testing under Linux, it is easy to kill everything off on the
same interrupt as the pcmcia (namely USB, sound, ethernet). Now when
I do this I can transfer large quantities of data around and I get
no disconnects, where previously I would have. Clearly there is something
in Maxtors assertion that the sharing of the interrupt is causing
problems.

To add to the mix, a very old 2.4.5 kernel with the old IEEE1394 code
does not suffer these same problems. So in addition to it being
related to the sharing of interrupts it is clearly a software problem.

Further experimentation also shows that provided the two firewire hard
drives are less than 50% full they also do not suffer from the disconnects.
Rather hard to explain this one but certainly true.

My question is this, where should I look to further narrow the problem
down and does anyone have any ideas what the problem might be?

JAB.


-- 
Jonathan A. Buzzard                 Email: jonathan@buzzard.me.uk
Northumberland, United Kingdom.       Tel: +44 1661-832195





