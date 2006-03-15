Message-ID: <4417ED95.300@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC] Broken SBP-2 devices
References: <m33bhll3k9.fsf_-_@localhost.localdomain>	<4416B19F.7040601@s5r6.in-berlin.de>	<m3irqhxjw1.fsf@localhost.localdomain>	<4416E069.9000702@s5r6.in-berlin.de>	<m3d5goy7yw.fsf@localhost.localdomain>	<44175A18.3040008@s5r6.in-berlin.de>	<20060315084446.GB4128@pirates.ivistar.de> <m34q20xdis.fsf@localhost.localdomain>
In-Reply-To: <m34q20xdis.fsf@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 15 02:35:13 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathieu Chouquet-Stringer <ml2news@free.fr>
Cc: Andreas Micklei <andreas.micklei@ivistar.de>, linux1394-devel@lists.sourceforge.net, bcollins@debian.org

Mathieu Chouquet-Stringer wrote:
>   Vendor: Apple     Model: iPod              Rev: 1.62
>   Type:   Direct-Access-RBC                  ANSI SCSI revision: 00

This reminds me. I have to have a look at this ANSI SCSI revision field.
I think we enforced a minimum of 2 in earlier Linux releases but our
routine has become ineffective in the last releases.
-- 
Stefan Richter
-=====-=-==- --== -====
http://arcgraph.de/sr/



