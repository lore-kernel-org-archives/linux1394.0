Subject: Re: ohci1394: no interrupt on iso receive
From: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
In-Reply-To: <200406031234.i53CYlCh023763@einhorn.in-berlin.de>
References: <200406031234.i53CYlCh023763@einhorn.in-berlin.de>
Message-Id: <1086334669.6121.2.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun  4 00:39:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ok, my turn ;) 

The problem is simple. I just send too few iso packets. 
The int will only be generated after some data arrived the card.

Thanx! 




