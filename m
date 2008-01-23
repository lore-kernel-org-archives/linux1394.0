Message-ID: <4797915C.60806@redhat.com>
Date: Wed, 23 Jan 2008 14:11:24 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: giving up on config rom issues
References: <tkrat.1252198906dd70f1@s5r6.in-berlin.de>	<4792DF1E.1030305@redhat.com>	<47932E89.1010804@s5r6.in-berlin.de>	<47938A35.2060905@redhat.com>
	<4796526F.409@redhat.com> <4796D305.4000405@redhat.com>
	<4796EDEA.8050109@s5r6.in-berlin.de> <479757D2.8040702@redhat.com>
	<47976479.3030708@s5r6.in-berlin.de> <479775D8.7010501@redhat.com>
	<47977921.8000706@s5r6.in-berlin.de>
In-Reply-To: <47977921.8000706@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Jarod Wilson wrote:
>> I can certainly back
>> out the rom reading parts and retest if you think it'd be worthwhile though.
> 
> Yes please, because it's always good to know which fixed what.

It does indeed seem the rom reading changes are unnecessary, things behave the
same with those bits backed out.


-- 
Jarod Wilson
jwilson@redhat.com




