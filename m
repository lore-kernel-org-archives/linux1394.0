Subject: Re: loop_iterate returns a -1
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3FE09C56.8040106@key.net>
References: <3FE09C56.8040106@key.net>
Message-Id: <1071897930.28368.13.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 19 21:26:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, "Hill, Russel" <RHill@key.net>

Do you have a raw1394 callback returning a -1 ?

On Wed, 2003-12-17 at 13:11, Travis Griggs wrote:
> why does this happen? I've googled and looked raw1394.h, but it doesn't 
> give a lot of detail. I've got a library that an application uses to 
> grab a picture over 1394. It fails loop_iterate with a -1. I'm not doing 
> a select/poll at all. perror doesn't show anything though. If I build a 
> little standalone app it works fine. In the library mode, the calling 
> application sets up a separate pthread to call from. I'm running about a 
> six month old version of the driver on 2.4.20. I know, update, I'm 
> hoping 2.6 will hurry up, and then I'll just make the big jump there.




