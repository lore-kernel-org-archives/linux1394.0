From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: AW: Problems with new rawISO - API.
Message-ID: <20021126142904.A10981@morpheus>
References: <JLEJKDDDJJPLMPDKAIMOAEACCBAA.kuebler@ira.uka.de> <1038333233.19637.343.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1038333233.19637.343.camel@kino.dennedy.org>; from dan@dennedy.org on Tue, Nov 26, 2002 at 12:53:53PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 11:30:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Carsten K?bler <kuebler@ira.uka.de>, "Linux1394-Devel@Lists.     Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> Change the return in your ISOPutter callback to return 0 instead of 1.

Officially the return value from the packet handler should be one of
enum raw1394_iso_disposition. (eg RAW1394_ISO_OK). I may have
forgotten to put that in the docs...

Dan



