Subject: Re: hang on everything past 2.4.20
From: Jonathan Wolfe <jwolfe@graphics.csail.mit.edu>
In-Reply-To: <20040303220753.GI1078@phunnypharm.org>
References: <1078176495.1943.6.camel@eclerk.csail.mit.edu>
	 <20040301221514.GJ1078@phunnypharm.org>
	 <1078182615.1644.17.camel@eclerk.csail.mit.edu>
	 <20040301232426.GM1078@phunnypharm.org>
	 <1078351274.1656.13.camel@eclerk.csail.mit.edu>
	 <20040303220753.GI1078@phunnypharm.org>
Message-Id: <1078432429.1680.2.camel@eclerk.csail.mit.edu>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  4 12:55:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> Ok, what if you get the latest in the 2.4 branch and comment out the
> line in ohci1394.c that looks like this:
> 
>        .isoctl =               ohci_isoctl,
> 
> Do things work then?

Yes, although Coriander now displays the Receive rate as always 0 (I
assume because the signal to actually begin transmitting did not go
through).  I put the line back and hung when I clicked Display after
already hitting Receive and Start.




