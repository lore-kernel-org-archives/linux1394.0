Subject: RE: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGOENFBKAB.mknecht@controlnet.com>
References: <NDBBLGIKBJENLAMOLFHGOENFBKAB.mknecht@controlnet.com>
Message-Id: <1047419447.10181.331.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 13:52:06 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-03-11 at 18:10, Mark Knecht wrote:

> Assume for simplicities sake, and for arguments sake (making a simple
> argument?) ;-) that the audio subsystem is running at the default sample
> rate for Jack - 48KHz. 1394 Iso cycles are running at 8KHz, which means that
> for each Iso cycle we expect to send something close to 6 bytes of data.

How do you derive that 6 bytes?

-- 
Bob Ham <rah@bash.sh>




