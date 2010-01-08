Date: Fri, 8 Jan 2010 18:59:56 +0000
From: Matthew Garrett <mjg59@srcf.ucam.org>
Subject: OHCI PME events from D3?
Message-ID: <20100108185956.GA3732@srcf.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm trying to add runtime power management support to the ohci driver. 
However, when I enable PME generation and put the chip into D3, I don't 
get a PME generated when I attach a device to the port. I've tested this 
with a Ricoh and a VIA part with the same behaviour, so I suspect I'm 
missing something obvious. The spec isn't really helping though. Does 
anyone know if there's some further chip configuration that's required 
in order to get ohci devices to generate PMEs when asleep?

-- 
Matthew Garrett | mjg59@srcf.ucam.org



