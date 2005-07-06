Subject: Re: Isoch data length in header
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <42CC1E97.4030208@s5r6.in-berlin.de>
References: <14669C437B5AFC80D319380C@[10.0.0.14]>
	 <42CC1E97.4030208@s5r6.in-berlin.de>
Message-Id: <1120678061.29518.17.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  6 12:30:29 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Wed, 2005-07-06 at 20:10 +0200, Stefan Richter wrote:
> Kenneth Porter wrote:
> > Does the length in the isoch header include the header and 2 CRC 
> > quadlets? I've been assuming it doesn't and only includes the payload. 
> 
> The spec says the header's data_length component specifies the size of 
> the "data field". The data_CRC quadlet is not part of the "data field". 
> Your assumption is correct.

Sorry my reply was not referring to the header field. However, I
believe, as a subtlety, if an empty packet is sent (zero data length),
then it does not include the data CRC.





