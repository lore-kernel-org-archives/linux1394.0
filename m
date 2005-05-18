Subject: Re: [patch] rawiso buffer leak - take 2
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <EDA0386667E99A4CAC673109B023D2B65E12F0@exnswn2-syd.nexus.csiro.au>
References: <EDA0386667E99A4CAC673109B023D2B65E12F0@exnswn2-syd.nexus.csiro.au>
Message-Id: <1116471481.13884.53.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 18 20:06:51 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Keith.Bengston@csiro.au
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2005-05-16 at 10:17 +1000, Keith.Bengston@csiro.au wrote:
> This patch fixes a memory leak with the circular buffers used to hold
> incoming Isochronous packets from an OHCI interface.
I applied this patch with minor formatting touchups.
I have been testing it over the past couple days as well.






