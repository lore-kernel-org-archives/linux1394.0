Message-ID: <42A0B136.7070300@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Port in docking station fails, internal one is OK
References: <20050602224427.GB11064@erebor.esa.informatik.tu-darmstadt.de>
In-Reply-To: <20050602224427.GB11064@erebor.esa.informatik.tu-darmstadt.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  3 12:36:57 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Andreas Koch wrote:
> 	ohci1394: fw-host0: Runaway loop while stopping context: ...

Such errors have been seen in the past on PCs that had problems with PCI 
resources. This is a hint that it might indeed be an issue with the bus 
bridge which would be out of ohci1394's hands, but I am absolutely not 
sure about it.
-- 
Stefan Richter
-=====-=-=-= -==- ---==
http://arcgraph.de/sr/



