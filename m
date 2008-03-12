Message-ID: <47D7FBBE.9000707@s5r6.in-berlin.de>
Date: Wed, 12 Mar 2008 16:50:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: some more giving-up-on-config-rom diagnosis
References: <tkrat.a5a0e98a441b28ff@s5r6.in-berlin.de>	<200803101538.24711.jwilson@redhat.com>
	<200803121101.49459.jwilson@redhat.com>
In-Reply-To: <200803121101.49459.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Locally, to prevent 
> myself from making stupid conversion mistakes, I checked for a >= 0 return 
> value and printed 0x%x in that case, %d if < 0. A bit messier, but less 
> error-prone for me.

I'm not planning to submit the patch as-is.  I will post a very much
reduced version RSN.  The AT/AR event logging patch makes most of the
giving-up-on-config-rom diagnosis patch obsolete.  I will see how
detailed the return code logging has to remain and take care to log it
in a proper format.
-- 
Stefan Richter
-=====-==--- --== -==--
http://arcgraph.de/sr/



