Message-ID: <4797B3E7.7010503@s5r6.in-berlin.de>
Date: Wed, 23 Jan 2008 22:38:47 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: giving up on config rom issues
References: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>	<4792DF1E.1030305@redhat.com>	<47932E89.1010804@s5r6.in-berlin.de>	<47938A35.2060905@redhat.com>	<4796526F.409@redhat.com>
	<4796D305.4000405@redhat.com>	<4796EDEA.8050109@s5r6.in-berlin.de>
	<479757D2.8040702@redhat.com>	<47976479.3030708@s5r6.in-berlin.de>
	<479775D8.7010501@redhat.com>	<47977921.8000706@s5r6.in-berlin.de>
	<4797915C.60806@redhat.com>
In-Reply-To: <4797915C.60806@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> It does indeed seem the rom reading changes are unnecessary,

I'm slightly surprised.  This means that compiler and/or hardware really
do optimize these accesses in ways that let things break --- even on
simple x86 PCs --- if we don't put the barriers in.
-- 
Stefan Richter
-=====-==--- ---= =-===
http://arcgraph.de/sr/



