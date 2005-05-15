From: Matthias =?iso-8859-1?q?H=E4nel?= <matthias@php-site.de>
Subject: Re: Preemptible Kernel
References: <48d5310c1c2a361e07a86b94b3cca51e@key.net>
In-Reply-To: <48d5310c1c2a361e07a86b94b3cca51e@key.net>
MIME-Version: 1.0
Message-Id: <200505151659.38293.matthias@php-site.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 15 08:00:02 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Travis,

> One question I have is if others are using the Preemptible Kernel
> option when compiling their kernels/drivers? Does/should this option
> have any effect either way on the behavior of the
> ieee1394/ohci1394/raw1394 drivers?
I use this option to run my aplication sometimes and I couldn't find anything 
that works not as expected. The behaviour is/should be the same. I can only 
speak for asynchronous transfer but I assume it is the same for isoc.

best regards
Matthias



