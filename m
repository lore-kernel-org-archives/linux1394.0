From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [PATCH] Remove amdtp, cmp drivers.
References: <20051110203047.GI14318@conscoop.ottawa.on.ca>
In-Reply-To: <20051110203047.GI14318@conscoop.ottawa.on.ca>
MIME-Version: 1.0
Message-Id: <200511120926.41829.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 12 09:31:01 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jody McIntyre <scjody@modernduck.com>, Adrian Bunk <bunk@stusta.de>

On Thursday 10 November 2005 12:30 pm, Jody McIntyre wrote:
> Remove the Audio and Music Data Transmission Protocol driver and the
> Connection Management Procedures driver.  These are incomplete, have never
> worked, and are better implemented in userland via raw1394 (see
> http://freebob.sourceforge.net/ for example.)

As a user and developer involved with Linux 1394 since 2000, I can vouch for 
these claims. The modules are "deadwood," and I second the nomination for 
their removal.
+-DRD-+



