Message-ID: <41B1DFCF.6090903@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: bug in iec61883_plug_get ?
References: <41B1D492.3020807@joow.be> <1102171520.3794.91.camel@kino.dennedy.org>
In-Reply-To: <1102171520.3794.91.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  4 06:59:00 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:

>Are you sure you are passing a valid node ID?
>You can not use just a simple number like 1 or 2 (the phy id). It needs
>to be (0xffc0 | phyid). The upper bits set the bus id portion of the
>node id.
>
>
>
>  
>
that was the problem indeed.

I do find it strange that the printf statement still gives such strange 
values.

thanks!

Pieter



