Message-ID: <52146256.3040107@gmail.com>
Date: Wed, 21 Aug 2013 08:46:46 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: Reallocation of iso resources in libraw1394
References: <CAK6iBz-nJZz+P-TpfdpCZ-Fe1bU8LEK+x48ogBMGbSD9ibqFjw@mail.gmail.com>
In-Reply-To: <CAK6iBz-nJZz+P-TpfdpCZ-Fe1bU8LEK+x48ogBMGbSD9ibqFjw@mail.gmail.com>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi!

> The first question I have is will my bus_reset_handler called for every
> single bus reset event on the bus? If not, will my bus_reset_handler
> called for the last bus reset that occurred?

O.k., at least for these two questions I got an answer. My 
bus_reset_handler will NOT be called for every single bus reset but it 
will be called for the last.

Regards,

Stephan




