From: Andrew de Quincey <adq_dvb@lidskialf.net>
Subject: Re: 2.6.0-test7 nforce2 ipod problem
References: <200310170024.01678.adq_dvb@lidskialf.net> <200310221631.59791.adq_dvb@lidskialf.net> <20031022152725.GA518@phunnypharm.org>
In-Reply-To: <20031022152725.GA518@phunnypharm.org>
MIME-Version: 1.0
Message-Id: <200310221922.44543.adq_dvb@lidskialf.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 22 11:56:12 2003
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> Can you give me the run down so far of your problem again. Sorry, I've
> been dealing with so many issues the past couple of days, I've lost some
> details. Just a quick summary of what kernels/linux1394 code works and
> doesn't work.

Yeah, know the feeling :)

Anyway:

2.6.0-test7 doesn't work (I've tried both modules and statically linked)
2.5.30 doesn't work (the earliest I've tried so far)
2.4.20 works.
2.4.21 works.

I will try 2.4.22 tomorrow (too much wine right now :)

I thought it might be another ACPI IRQ problem, despite all my efforts... but 
it doesn't work with ACPI disabled.




