From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310221922.44543.adq_dvb@lidskialf.net> <200310230136.22824.adq_dvb@lidskialf.net>
In-Reply-To: <200310230136.22824.adq_dvb@lidskialf.net>
MIME-Version: 1.0
Message-Id: <200310261655.00647.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Oct 26 08:57:02 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> Its working fine in Windows XP however (dual booted on the same machine).

Very weird! None of the earlier kernels worked either. 
Windows XP always works no matter what.
Linux actually worked for one trial... it saw the device, and I could use it 
normally.
However, apart from that one time it doesn't see the ipod.

It is not the ipod: I have tried it on another non-nforce machine (under 
linux) and it is fine. I have tried another ipod on the nforce machine, and 
it does not work either.

This looks like linux is not doing something correctly. 

Does anyone happen to have the nforce2 docs for the firewire controller? If 
they're under an NDA, I can send information and try patches....





