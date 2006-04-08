From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [patch] libavc1394 fix for improper handling of INTERIM responses
References: <4433EC88.6030605@joow.be> <200604061001.47606.gene.heskett@verizon.net>
In-Reply-To: <200604061001.47606.gene.heskett@verizon.net>
MIME-Version: 1.0
Message-Id: <200604081200.21457.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  8 12:06:02 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, gene.heskett@verizononline.net

On Thursday 06 April 2006 07:01, Gene Heskett wrote:
> On Wednesday 05 April 2006 12:12, Pieter Palmers wrote:
> >The response data of a response after an INTERIM response is discarded
> >in the receive handler. this patch fixes this.
> >
> >Pieter
>
> But will it make my Sony DCR-TVR460 camera work again?  It been busted
> since 2.6.13-rc1.

Hi Gene, I have been seeing your warning flags. I am using Kino and dvgrab on 
2.6.15 just fine.



