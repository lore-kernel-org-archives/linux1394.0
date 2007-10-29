Message-ID: <47260EDB.9050904@s5r6.in-berlin.de>
Date: Mon, 29 Oct 2007 17:48:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: fw-ohci: log a note about unsupported features
References: <tkrat.1dcf589cd9600ca0@s5r6.in-berlin.de>
	<4725C209.5040109@joow.be>
In-Reply-To: <4725C209.5040109@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
> I would like to note that IMHO the juju drivers should not be considered 
> for inclusion in any distro without support for ISO on OCHI 1.0. These 
> cards are far to common.

That's right.  Even among currently sold cards and motherboards with
FireWire 400 are quite a lot which implement only OHCI 1.0.  There are
now respective reports and complaints coming up in the Fedora bugtracker.

(If I had fully realized the impact of this issue in early summer, I
might have planned my projects differently and could have done something
about it.  But this opportunity passed by; now I have too little spare
time again to look into this myself before the end of the year.  Maybe
the Fedora developers take care of it.)
-- 
Stefan Richter
-=====-=-=== =-=- ===-=
http://arcgraph.de/sr/



