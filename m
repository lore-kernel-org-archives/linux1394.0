From: Dan Dennedy <dan@dennedy.org>
Subject: Re: Cmp library removal from the kernel and its functionalities.
Date: Thu, 21 Jun 2007 19:55:22 -0700
References: <CD298C1118B2474D82316D2DA7D2D41BA60889@korreo.ikerlan.es>
In-Reply-To: <CD298C1118B2474D82316D2DA7D2D41BA60889@korreo.ikerlan.es>
MIME-Version: 1.0
Message-Id: <200706211955.22574.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-6"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Bilbao Josu <JBilbao@ikerlan.es>

On Wednesday 20 June 2007 01:02, Bilbao Josu wrote:
> Dear all,
> I have read (in comments from www.linux1394.org) that "cmp" driver has
> been removed from the kernel 2.6.16 release and above, and it seems that
> their functionality is provided by libiec61883.
>
> Nevertheless, there is a cmp functionality that I haven't found in this
> library, the one that maps the address range from 900 ...(and above)
> (related with the oPCR and oMPR registers) and that gives support for
> the asynchronous access for these addresses.

See libiec61883/examples/test-plugs.c for an example of how to use what the 
library provides.



