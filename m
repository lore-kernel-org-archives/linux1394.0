From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
Subject: firewire with embedded linux on ARM
Message-ID: <18188.1102539549@www53.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  8 13:00:09 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi, 
 
we are considering using linux as an embedded OS in an ARM based device. 
So I've got some questions: 
Does the driver work with non-PCI chipsets, i.e. with chipsets directly 
attached to the processor ? 
If yes, which ones ? 
Does/should it work on little endian ARM (Intel XScale) ? 
What about the iso sending modes ? We would need to feed data into the 
iso channel using the data mover interface of the firewire chip, which 
would then be fed by data coming from an FPGA. What would be required to 
make this work ? 
 
Thanks for any hints 
Alex 
 

-- 
NEU +++ DSL Komplett von GMX +++ http://www.gmx.net/de/go/dsl
GMX DSL-Netzanschluss + Tarif zum supergünstigen Komplett-Preis!



