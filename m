Subject: Re: [PATCH 1/11] Remove "select NET"
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <10342.1107328514@www14.gmx.net>
References: <20050201205435.GZ18202@conscoop.ottawa.on.ca>
	 <10342.1107328514@www14.gmx.net>
Message-Id: <1107352283.4368.5.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  2 05:58:37 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: Jody McIntyre <scjody@modernduck.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2005-02-02 at 08:15 +0100, Alexander Neundorf wrote:
> > On Tue, Feb 01, 2005 at 12:04:41PM -0800, Randy.Dunlap wrote: 
> >  
> > > NET is selected because the linux1394 core uses SKBs. 
> >  
> > OK.  Should we add 
> > select NET 
> > or go with 
> > depends on (PCI && NET) || BROKEN 
>               ^^^ 
>  
> Wasn't there a few weeks ago a patch for the 1394 driver to make it work 
> without PCI, e.g. for embedded devices ? What has happened with this 
> patch ? 

Yes, I flagged the email to revisit. I did not feel comfortable with
that change at the time. There were a lot of non-1394 changes in the
patch too, and I was not sure if we would be affected by not merging
them into our local trees too.





