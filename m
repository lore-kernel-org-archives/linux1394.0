From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Problems with new rawISO - API.
Message-ID: <20021126044636.A10353@morpheus>
References: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de>
Mime-Version: 1.0
In-Reply-To: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de>; from kuebler@ira.uka.de on Tue, Nov 26, 2002 at 08:37:04AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 01:47:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Carsten K?bler <kuebler@ira.uka.de>
Cc: "Linux1394-Devel@Lists. Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

* Carsten K?bler (kuebler@ira.uka.de) wrote:
> I tried to use the new raw1394 iso API. I use the attached two programs from
> this mailinglist.
> 
> --> no iso transmission. isodump receive no iso transmission. I think both
> programs should print several times "In handler" and other informations.

Right... Are you using the very latest versions of ieee1394 and libraw
from SVN? rawiso only became functional in the last week or two.

There are no examples that I know of yet, the API is very new. I think
Dan Dennedy is going to use rawiso for part of his DDR software.

Regards,
Dan






