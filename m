Message-ID: <1038419561.3de506699a33c@webmail.inf.ufsc.br>
From: Leonardo Soares Paulino <soares@inf.ufsc.br>
Subject: Async Stream Packtes
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 27 10:07:03 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

 I'm developing a linux driver over ieee1394 and I have a problem...

 I need send async buffers over 100k and I am using some like that:

send(void *buffer, int size) {
   
   int offset = 0;
   while (size > 0) {

      hpsb_write(host, node, generation, addr, buffer + offset, length);
      size -= 2048;
      offset += 2048;
  }
}

 I obtain just 3.8 Mpbs....... Can I (and how) use Async Stream Packets??? Any 
Idea or example??

Thanks.

Leonardo Soares Paulino









